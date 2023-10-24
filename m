From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbls: minor fixes
Date: Tue, 24 Oct 2023 05:49:03 +0000
Message-ID: <261124.rc1369655564@nixpkgs.nixlore.dev>
In-Reply-To: <261124.patch.b1b7cbb380c5@nixpkgs.nixlore.dev>
References: <261124@nixpkgs.nixlore.dev> <261124.patch.b1b7cbb380c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261124#discussion_r1369655564
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tbls/default.nix b/pkgs/tools/misc/tbls/default.nix
> @@ -1,6 +1,7 @@
>  { lib
>  , buildGoModule
>  , fetchFromGitHub
> +, installShellFiles

```suggestion
, installShellFiles
, stdenv
```
