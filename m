From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fava: 1.29 -> 1.30
Date: Thu, 23 Jan 2025 10:54:13 +0000
Message-ID: <374904.rc1926779176@nixpkgs.nixlore.dev>
In-Reply-To: <374904.patch.cc6f8088fe44@nixpkgs.nixlore.dev>
References: <374904@nixpkgs.nixlore.dev> <374904.patch.cc6f8088fe44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374904#discussion_r1926779176
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fava/package.nix b/pkgs/by-name/fa/fava/package.nix
> @@ -6,12 +6,12 @@
>  
>  python3Packages.buildPythonApplication rec {
>    pname = "fava";
> -  version = "1.28";
> +  version = "1.29";

PR title is wrong, and somehow CI didn't find the changed package
