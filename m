From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse-backup: 2.4.28 -> 2.4.33
Date: Wed, 14 Feb 2024 00:20:21 +0000
Message-ID: <288617.rc1488746229@nixpkgs.nixlore.dev>
In-Reply-To: <288617.patch.0ccb43352969@nixpkgs.nixlore.dev>
References: <288617@nixpkgs.nixlore.dev> <288617.patch.0ccb43352969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288617#discussion_r1488746229
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/clickhouse-backup/default.nix b/pkgs/development/tools/database/clickhouse-backup/default.nix
> @@ -7,13 +7,13 @@
> [...]
>  buildGoModule rec {
>    pname = "clickhouse-backup";
> -  version = "2.4.28";
> +  version = "2.4.30";
>  
>    src = fetchFromGitHub {
>      owner = "AlexAkulov";
>      repo = pname;

```suggestion
    repo = "clickhouse-backup";
```
#277994
