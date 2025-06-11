From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.apsw: 3.46.1.0 -> 3.48.0.0
Date: Wed, 11 Jun 2025 20:52:22 +0000
Message-ID: <408627.c2964157065@nixpkgs.nixlore.dev>
In-Reply-To: <408627@nixpkgs.nixlore.dev>
References: <408627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408627#issuecomment-2964157065
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 408627`
Commit: `443b563ce812cdb4cbb9b8b4cb9cf36931bc701a`

---
### `x86_64-linux`

  :fast_forward: 9 packages marked as broken and skipped:

- matrix-commander
- matrix-commander.dist
- opsdroid
- opsdroid.dist
- pantalaimon
- pantalaimon-headless
- pantalaimon-headless.dist
- pantalaimon.dist
- weechatScripts.weechat-matrix

  :x: 2 packages failed to build:

- s3ql
- s3ql.dist

  :white_check_mark: 114 packages built:

- activitywatch
- aw-notify
- aw-notify.dist
- aw-qt
- aw-qt.dist
- aw-watcher-afk
- aw-watcher-afk.dist
- aw-watcher-window
- aw-watcher-window.dist
- calibre
- cgt-calc
- cgt-calc.dist
- cozy
- dep-scan
- dep-scan.dist
- etesync-dav
- etesync-dav.dist
- frigate
- gwe
- open-webui
- open-webui.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- private-gpt
- private-gpt.dist
- python312Packages.appthreat-vulnerability-db
- python312Packages.appthreat-vulnerability-db.dist
- python312Packages.apsw
- python312Packages.apsw.dist
- python312Packages.aw-client
- python312Packages.aw-client.dist
- python312Packages.aw-core
- python312Packages.aw-core.dist
- python312Packages.etesync
- python312Packages.etesync.dist
- python312Packages.flask-admin
- python312Packages.flask-admin.dist
- python312Packages.flask-security
- python312Packages.flask-security.dist
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.langgraph-prebuilt
- python312Packages.langgraph-prebuilt.dist
- python312Packages.langgraph.dist
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.peewee
- python312Packages.peewee-migrate
- python312Packages.peewee-migrate.dist
- python312Packages.peewee.dist
- python312Packages.pgvector
- python312Packages.pgvector.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- semgrep (python312Packages.semgrep)
- semgrep.dist (python312Packages.semgrep.dist)
- python312Packages.txtai
- python312Packages.txtai.dist
- whispers (python312Packages.whispers)
- whispers.dist (python312Packages.whispers.dist)
- python312Packages.wtf-peewee
- python312Packages.wtf-peewee.dist
- python312Packages.yfinance
- python312Packages.yfinance.dist
- python313Packages.appthreat-vulnerability-db
- python313Packages.appthreat-vulnerability-db.dist
- python313Packages.apsw
- python313Packages.apsw.dist
- python313Packages.aw-client
- python313Packages.aw-client.dist
- python313Packages.aw-core
- python313Packages.aw-core.dist
- python313Packages.etesync
- python313Packages.etesync.dist
- python313Packages.flask-admin
- python313Packages.flask-admin.dist
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.peewee
- python313Packages.peewee-migrate
- python313Packages.peewee-migrate.dist
- python313Packages.peewee.dist
- python313Packages.pgvector
- python313Packages.pgvector.dist
- python313Packages.private-gpt
- python313Packages.private-gpt.dist
- python313Packages.semgrep
- python313Packages.semgrep.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.whispers
- python313Packages.whispers.dist
- python313Packages.wtf-peewee
- python313Packages.wtf-peewee.dist
- python313Packages.yfinance
- python313Packages.yfinance.dist
- route-detect
- route-detect.dist
- sqlite-web
- sqlite-web.dist
- sublime-music
- sublime-music.dist
- swaggerhole
- swaggerhole.dist
- unbook
- vorta
- vorta.dist

---

Error logs: `x86_64-linux`

s3ql
<pre>    len_ = self._sock.recv_into(memoryview(rbuf.d)[rbuf.e :])
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/ssl.py", line 1251, in recv_into
    return self.read(nbytes, buffer)
           ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/ssl.py", line 1103, in read
    return self._sslobj.read(len, buffer)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ssl.SSLError: [SSL: UNEXPECTED_EOF_WHILE_READING] unexpected eof while reading (_ssl.c:2580)
=============================== warnings summary ===============================
t3_fs_api.py::test_create_open
  /build/source/tests/conftest.py:131: ResourceWarning: unclosed file <_io.BufferedRandom name='/build/tmpbf_w6jjt'>
    gc.collect()
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/t0_http.py::test_aborted_write2[ssl] - ssl.SSLError: [SSL: UNEXPECTED_EOF_WHILE_READING] unexpected eof while read...
============ 1 failed, 344 passed, 53 skipped, 1 warning in 45.92s =============</pre>
