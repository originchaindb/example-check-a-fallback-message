# Check a fallback message

**Digital signage** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#4006) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#check-a-fallback-message)

**What does the visitor see if the network drops?** An information screen needs a useful response even if the assistant is unavailable. A saved message or a help sign can keep someone from staring at a blank panel.

Unplug the network in a pretend test. If a screen has no saved copy, look for a simple instruction telling visitors where to ask.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-check-a-fallback-message.git
cd example-check-a-fallback-message
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | connected | cached | message |
| --- | --- | --- | --- |
| A | 1 | 1 | Current |
| B | 0 | 1 | Saved |
| C | 0 | 0 | Blank |
| D | 0 | 0 | Help |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.screens` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id, cached, message
FROM unishop.screens
WHERE connected = 0
ORDER BY id;
```

Read the disconnected rows. B has saved content. C and D both lack a saved copy, but their messages differ.

### 2. Answer the question

```sql
SELECT id
FROM unishop.screens
WHERE connected = 0
AND cached = 0
AND message = 'Blank';
```

Look for a blank screen with no connection and no cache. Only C needs a fallback under this rule.

```json
[
  {
    "id": "C"
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.


## Try a change

Replace Blank with Help and repeat. Test whether the help directions themselves are current before a real launch.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
