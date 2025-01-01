From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlfluff: 3.2.5 -> 3.3.0
Date: Wed, 01 Jan 2025 09:30:57 +0000
Message-ID: <369901.rc1900358799@nixpkgs.nixlore.dev>
In-Reply-To: <369901.patch.4f75a1919ced@nixpkgs.nixlore.dev>
References: <369901@nixpkgs.nixlore.dev> <369901.patch.4f75a1919ced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369901#discussion_r1900358799
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlfluff/package.nix b/pkgs/by-name/sq/sqlfluff/package.nix
> @@ -6,14 +6,14 @@
> [...]
> -  version = "3.2.5";
> +  version = "3.3.0";
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "sqlfluff";
>      repo = "sqlfluff";
>      rev = "refs/tags/${version}";

We could use tag here
