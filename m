From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go_1_23 is not exported for non-Darwin systems
Date: Mon, 23 Sep 2024 09:57:32 +0000
Message-ID: <343923.c2367744950@nixpkgs.nixlore.dev>
In-Reply-To: <343923@nixpkgs.nixlore.dev>
References: <343923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343923#issuecomment-2367744950
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix search nixpkgs go_1_23
error: no results for the given search term(s)!

~ 
❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.7, NixOS, 24.05 (Uakari), 24.05.20240830.6e99f2a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `""`
 - nixpkgs: `/nix/store/1h99qq6970gkx3j0m9w4yrrl9y99y1nk-source`
```

My current understanding is that the tarball cache for nix flakes expires every hour or so. Is that still the case?
