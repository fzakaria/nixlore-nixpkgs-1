From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.11.prawcore
Date: Fri, 27 Oct 2023 19:29:52 +0000
Message-ID: <263839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263839
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build python3.11.prawcore

### Build log
```
error: builder for '/nix/store/jlwq10zgyn825nnwbqd33lfhmyz201bl-python3.11-prawcore-2.4.0.drv' failed with exit code 1;
       last 10 log lines:
       >
       > prawcore/requestor.py:70: RequestException
       > =========================== short test summary info ============================
       > FAILED tests/integration/test_authorizer.py::TestAuthorizer::test_revoke__access_token_with_refresh_set - prawcore.exceptions.RequestException: error with request 'MockHTTPResponse'...
       > FAILED tests/integration/test_authorizer.py::TestAuthorizer::test_revoke__access_token_without_refresh_set - prawcore.exceptions.RequestException: error with request 'MockHTTPResponse'...
       > FAILED tests/integration/test_authorizer.py::TestAuthorizer::test_revoke__refresh_token_with_access_set - prawcore.exceptions.RequestException: error with request 'MockHTTPResponse'...
       > FAILED tests/integration/test_authorizer.py::TestScriptAuthorizer::test_refresh__with_scopes - prawcore.exceptions.RequestException: error with request 'MockHTTPResponse'...
       > ERROR tests/integration/test_sessions.py::TestSession::test_request__patch - prawcore.exceptions.RequestException: error with request 'MockHTTPResponse'...
       > ==================== 4 failed, 98 passed, 1 error in 0.68s =====================

```

### Notify maintainers
@fabaff 

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.7-zen2, NixOS, 23.11 (Tapir), 23.11.20231019.7c9cc5a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263839
