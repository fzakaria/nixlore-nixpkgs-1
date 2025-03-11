From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.captcha: 0.6.0 -> 0.7.1
Date: Tue, 11 Mar 2025 17:12:48 +0000
Message-ID: <385400.c2715116982@nixpkgs.nixlore.dev>
In-Reply-To: <385400@nixpkgs.nixlore.dev>
References: <385400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385400#issuecomment-2715116982
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
last 25 log lines:
       > tests/test_filesystem.py::TestFileSystemSession::test_filesystem_default
       >   /nix/store/cad6w77b7qjjidzq773ad2dq2ks2iqka-python3.13-flask-session-0.8.0/lib/python3.13/site-packages/flask_session/filesystem/filesystem.py:75: DeprecationWarning: FileSystemSessionInterface is deprecated and will be removed in a future release. Instead use the CacheLib backend directly.
       >     warnings.warn(
       >
       > tests/test_sqlalchemy.py::TestSQLAlchemy::test_use_signer
       > tests/test_sqlalchemy.py::TestSQLAlchemy::test_use_signer
       > tests/test_sqlalchemy.py::TestSQLAlchemy::test_use_signer
       > tests/test_sqlalchemy.py::TestSQLAlchemy::test_use_signer
       > tests/test_sqlalchemy.py::TestSQLAlchemy::test_use_signer
       > tests/test_sqlalchemy.py::TestSQLAlchemy::test_use_signer
       >   /nix/store/cad6w77b7qjjidzq773ad2dq2ks2iqka-python3.13-flask-session-0.8.0/lib/python3.13/site-packages/flask_session/sqlalchemy/sqlalchemy.py:168: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
       >     storage_expiration_datetime = datetime.utcnow() + session_lifetime
       >
       > tests/test_sqlalchemy.py::TestSQLAlchemy::test_use_signer
       > tests/test_sqlalchemy.py::TestSQLAlchemy::test_use_signer
       > tests/test_sqlalchemy.py::TestSQLAlchemy::test_use_signer
       > tests/test_sqlalchemy.py::TestSQLAlchemy::test_use_signer
       > tests/test_sqlalchemy.py::TestSQLAlchemy::test_use_signer
       >   /nix/store/cad6w77b7qjjidzq773ad2dq2ks2iqka-python3.13-flask-session-0.8.0/lib/python3.13/site-packages/flask_session/sqlalchemy/sqlalchemy.py:141: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
       >     if record and (record.expiry is None or record.expiry <= datetime.utcnow()):
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_memcached.py::TestMemcachedSession::test_memcached_default - ConnectionRefusedError: [Errno 61] Connection refused
       > ============ 1 failed, 5 passed, 1 deselected, 13 warnings in 2.49s ============
       For full logs, run 'nix log /nix/store/4gwpxvbs7varg4bfilgnp2i0d27873fh-python3.13-flask-session-0.8.0.drv'.
```
