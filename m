From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gup: 0.9.1 -> 0.9.2
Date: Mon, 02 Sep 2024 02:36:30 +0000
Message-ID: <336413.rc1740267651@nixpkgs.nixlore.dev>
In-Reply-To: <336413.patch.b9df781c54d0@nixpkgs.nixlore.dev>
References: <336413@nixpkgs.nixlore.dev> <336413.patch.b9df781c54d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336413#discussion_r1740267651
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gup/default.nix b/pkgs/development/tools/build-managers/gup/default.nix
> @@ -1,12 +1,12 @@
> [...]
> +  version = "0.9.2";
>    src = fetchFromGitHub {
>      owner = "timbertson";
>      repo = "gup";
> -    rev = "version-${version}";
> -    sha256 = "1wfw46b647rkalwds6547ylzy353b3xlklhcl2xjgj2gihvi30mx";
> +    rev = "version-0.9.2";
> +    sha256 = "06vjl34h09ifvc8z3g65yvqc1wic31bsgwfkzx469iilwdm4fpkd";

```suggestion
    hash = "sha256-bV5HauM0xmRI/9Pxp1cYLPLA8PbFvPER2y4mAMmgchs=";
```

Could you use this opportunity to update to SRI hash?
