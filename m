From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor texinfo and update 7.0.3 -> 7.1
Date: Mon, 19 Feb 2024 12:11:00 +0000
Message-ID: <289690.rc1494454951@nixpkgs.nixlore.dev>
In-Reply-To: <289690@nixpkgs.nixlore.dev>
References: <289690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289690#discussion_r1494454951
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/default.nix b/pkgs/development/tools/misc/texinfo/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +, gawk
> +, ncurses
> +, procps
> +, interactive ? false
> +}:
> +
> +let
> +  make-texinfo = (import ./common.nix) {

```suggestion
  make-texinfo = (import ./make-texinfo.nix) {
```
