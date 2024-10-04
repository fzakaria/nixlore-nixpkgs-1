From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gup: 0.9.1 -> 0.9.2
Date: Fri, 04 Oct 2024 12:51:52 +0000
Message-ID: <336413.rc1787671191@nixpkgs.nixlore.dev>
In-Reply-To: <336413.patch.b9df781c54d0@nixpkgs.nixlore.dev>
References: <336413@nixpkgs.nixlore.dev> <336413.patch.b9df781c54d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336413#discussion_r1787671191
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gup/default.nix b/pkgs/development/tools/build-managers/gup/default.nix
> @@ -1,12 +1,12 @@
> [...]
> -  version = "0.9.1";
> +  version = "0.9.2";
>    src = fetchFromGitHub {
> +    hash = "sha256-bV5HauM0xmRI/9Pxp1cYLPLA8PbFvPER2y4mAMmgchs=";
>      owner = "timbertson";
>      repo = "gup";
>      rev = "version-${version}";
> -    sha256 = "1wfw46b647rkalwds6547ylzy353b3xlklhcl2xjgj2gihvi30mx";

hash should stay at this line
