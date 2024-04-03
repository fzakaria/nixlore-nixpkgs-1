From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efivar: 38 -> 39
Date: Wed, 03 Apr 2024 17:50:26 +0000
Message-ID: <295673.rc1550207021@nixpkgs.nixlore.dev>
In-Reply-To: <295673.patch.3f23d3c92d1c@nixpkgs.nixlore.dev>
References: <295673@nixpkgs.nixlore.dev> <295673.patch.3f23d3c92d1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295673#discussion_r1550207021
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/efivar/default.nix b/pkgs/tools/system/efivar/default.nix
> @@ -2,42 +2,17 @@
> [...]
>    pname = "efivar";
> -  version = "38";
> +  version = "39";
>  
>    outputs = [ "bin" "out" "dev" "man" ];
>  
>    src = fetchFromGitHub {
>      owner = "rhinstaller";

Seems like the repo has moved to `rhboot`, so maybe fix the reference while at it?
