From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pypng: ref -> tag, update homepage, 0.20220715.0 -> 0.20231004.0
Date: Sat, 03 May 2025 15:26:36 +0000
Message-ID: <399313.rc2072415048@nixpkgs.nixlore.dev>
In-Reply-To: <399313@nixpkgs.nixlore.dev>
References: <399313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399313#discussion_r2072415048
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bilibili-api-python/default.nix b/pkgs/development/python-modules/bilibili-api-python/default.nix
> @@ -37,6 +37,7 @@ buildPythonPackage rec {
>    pythonRelaxDeps = [
>      "beautifulsoup4"
>      "lxml"
> +    "pillow"

I am surprised this is necessary; it builds successfully for me without this new relaxDep
