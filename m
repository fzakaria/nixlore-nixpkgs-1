From: "kylerisse" <kylerisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inetutils ping concurrent usage gives DUP! errors
Date: Sat, 23 Nov 2024 07:18:44 +0000
Message-ID: <331182.c2495379335@nixpkgs.nixlore.dev>
In-Reply-To: <331182@nixpkgs.nixlore.dev>
References: <331182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331182#issuecomment-2495379335
X-GitHub-Login: kylerisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same issue

```
> nix shell nixpkgs#nix-info --command nix-info -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/i6gkc17hw9a2kxf6qyv95j2x4djj55n7-source`
 ```
