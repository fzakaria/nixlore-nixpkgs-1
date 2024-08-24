From: "BridgerB" <BridgerB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: surrealdb-1.5.4
Date: Sat, 24 Aug 2024 01:14:43 +0000
Message-ID: <336907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336907
X-GitHub-Login: BridgerB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Attempt to build surrealdb version 1.5.4 on NixOS 24.11.
The build fails during the build phase.

### Build log
```
error: builder for '/nix/store/bnxga2xb1z0wvi3kadjs54ri0y53al6k-surrealdb-1.5.4.drv' failed with exit code 101;
       last 10 log lines:
       >    |
       > 83 |     let items: Box<_> = format_items
       >    |              ++++++++
       >
       >    Compiling crossbeam-deque v0.8.5
       >    Compiling headers v0.3.9
       >    Compiling proc-macro-crate v1.3.1
       > For more information about this error, try `rustc --explain E0282`.
       > error: could not compile `time` (lib) due to 1 previous error
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/bnxga2xb1z0wvi3kadjs54ri0y53al6k-surrealdb-1.5.4.drv'.
```
### Notify maintainers

@sikmir

@r-ryantm

@happysalada

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.5-zen1, NixOS, 24.11 (Vicuna), 24.11.20240821.c374d94`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/j8pbrsb3nybdap3hhg9kw0ffqd4rlbx6-source`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336907
