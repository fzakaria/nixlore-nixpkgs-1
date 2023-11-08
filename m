From: "becknik" <becknik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vscode-extensions.vadimcn.vscode-lldb
Date: Wed, 08 Nov 2023 23:17:08 +0000
Message-ID: <266353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266353
X-GitHub-Login: becknik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

```console
nix-shell -p vscode-extensions.vadimcn.vscode-lldb
```

### Build log

[personal gist](https://gist.github.com/becknik/cee851ab390cf20eaf293b20c8b1da84)

### Additional context

Original issue (now closed) with same built failure on Darwin aarch64 from a few months ago: #241235
Seems to be MacOS-specific...

### Notify maintainers

@nigelgbanks 
I'd really appreciate your thoughts on this, I'm basically a newbie to Nix :/

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m" 
 - system: `"x86_64-darwin"`
 - host os: `Darwin 23.1.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/jbecker/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266353
