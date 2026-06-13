# Jenner compatibility tests

This directory was added by a pull request from the
[Jenner](https://jenneranalytics.com) project. Each `tNNN_*` subdirectory
is a self-contained SAS test we built from code in this repository, so you
can confirm that Jenner — a SAS-compatible engine — runs your code and
produces the results you expect.

## What's in here

```
jenner-check/
├── README.md            # this file
├── run_jenner.sh        # runner for macOS / Linux
├── run_jenner.bat       # runner for Windows
├── run_jenner.sas       # SAS-native runner (run from a SAS session)
└── t001_customer_load/
    ├── script.sas       # the SAS script under test
    ├── autoexec.sas     # options applied before the script
    ├── expected.json    # the fields we pinned from a passing run
    ├── expected/        # a snapshot of what Jenner produced
    │   ├── log.txt
    │   ├── output.txt
    │   └── files.md     # links to the produced dataset / listing
    └── meta.json        # which source file the bundle came from
```

## How to run it

From inside `jenner-check/`, with `curl` available (ships with macOS and
every mainstream Linux distro):

```bash
cd jenner-check
./run_jenner.sh --all        # run every bundle, print a pass/fail summary
./run_jenner.sh t001_customer_load   # run just one bundle
```

On Windows, use `run_jenner.bat`. Each bundle is submitted to the hosted
Jenner API; the runner prints `status`, `exit_code`, and the listing for a
quick sanity check, and compares the result against the bundle's
`expected.json`.

You can also paste the script into the collaborative workspace at
[jenneranalytics.com](https://jenneranalytics.com) and run it there.

## Don't want future PRs from us?

Reply to this PR with `no-more-prs` (case-insensitive) anywhere in a
comment, or open an issue titled `jenner-check: opt out`. We'll record
your repo as do-not-contact and stop automated PRs.
