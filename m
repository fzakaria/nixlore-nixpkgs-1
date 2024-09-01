From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgcat: 1.1.1 -> 1.2.0
Date: Sun, 01 Sep 2024 11:34:06 +0000
Message-ID: <338411.rc1740084344@nixpkgs.nixlore.dev>
In-Reply-To: <338411.rc1739934370@nixpkgs.nixlore.dev>
References: <338411@nixpkgs.nixlore.dev> <338411.rc1739934370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338411#discussion_r1740084344
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/pgcat/default.nix b/pkgs/servers/sql/pgcat/default.nix
> @@ -3,46 +3,42 @@
> [...]
>    pname = "pgcat";
> -  version = "1.1.1";
> +  version = "1.2.0";
>  
>    src = fetchFromGitHub {
>      owner = "postgresml";
>      repo = "pgcat";
>      rev = "v${version}";

Need the `v`, since thats the tag naming convention pgcat uses.
Unless you're suggesting something else?
