From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: olive-editor
Date: Fri, 08 Dec 2023 22:45:38 +0000
Message-ID: <272832.c1847934743@nixpkgs.nixlore.dev>
In-Reply-To: <272832@nixpkgs.nixlore.dev>
References: <272832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272832#issuecomment-1847934743
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builds on latest master eaa482cddd4d6c05bb7a19f15717d32b068575a8

```
 nix-build -A olive-editor
/nix/store/94h96rkraldhyhjxqfk7q0dfiyxq2rqg-olive-editor-unstable-2023-06-12
```

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.4, NixOS, 24.05 (Uakari), 24.05.20231208.26117ab`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(kirillvr): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
