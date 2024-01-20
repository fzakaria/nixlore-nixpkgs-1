From: "manuelderuiter" <manuelderuiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: meilisearch@1.6.0 on x86_64-darwin
Date: Sat, 20 Jan 2024 09:37:23 +0000
Message-ID: <282283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282283
X-GitHub-Login: manuelderuiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
**nix run "nixpkgs#meilisearch"**

### Build log

```
 >   = note: ld: framework not found SystemConfiguration       
>           clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
>
>
> The following warnings were emitted during compilation:
>
> warning: meilisearch@1.6.0: vergen: could not find repository from '/private/tmp/nix-build-meilisearch-1.6.0.drv-1/source/meilisearch'; class=Repository (6); code=NotFound (-3)
>
> error: could not compile `meilisearch` (bin "meilisearch") due to previous error
For full logs, run 'nix log /nix/store/l9fgqiwnw6xbbrs4vybybc84ppwii87x-meilisearch-1.6.0.drv'.
```

https://gist.github.com/manuelderuiter/2e6ff73a32bd890b513b7d35ebdf9b4a for full output

### Additional context
PR #281316


### Notify maintainers
@happysalada 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 23.2.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `/Users/manuel/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282283
