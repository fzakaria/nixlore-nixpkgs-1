From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse-backup: 2.4.28 -> 2.4.33
Date: Wed, 14 Feb 2024 00:20:05 +0000
Message-ID: <288617.rc1488746076@nixpkgs.nixlore.dev>
In-Reply-To: <288617.patch.0ccb43352969@nixpkgs.nixlore.dev>
References: <288617@nixpkgs.nixlore.dev> <288617.patch.0ccb43352969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288617#discussion_r1488746076
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/clickhouse-backup/default.nix b/pkgs/development/tools/database/clickhouse-backup/default.nix
> @@ -7,13 +7,13 @@
> [...]
> +  version = "2.4.30";
>  
>    src = fetchFromGitHub {
>      owner = "AlexAkulov";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-lr2JntO8GcPYRnljjKM3+r67abufgE7izDLelhN1ze8=";
> +    sha256 = "sha256-7Ph0i45QlnDU2ZlZ1Dlw54LgHA+66DhaMeVNQVLNnrA=";

```suggestion
    hash = "sha256-7Ph0i45QlnDU2ZlZ1Dlw54LgHA+66DhaMeVNQVLNnrA=";
```
