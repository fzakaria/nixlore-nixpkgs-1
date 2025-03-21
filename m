From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llama-cpp-python: 0.3.6 -> 0.3.8
Date: Fri, 21 Mar 2025 20:01:37 +0000
Message-ID: <391734.rc2008258278@nixpkgs.nixlore.dev>
In-Reply-To: <391734.rc2007795772@nixpkgs.nixlore.dev>
References: <391734@nixpkgs.nixlore.dev> <391734.rc2007795772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391734#discussion_r2008258278
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llama-cpp-python/default.nix b/pkgs/development/python-modules/llama-cpp-python/default.nix
> @@ -85,6 +78,7 @@ buildPythonPackage rec {
>    nativeBuildInputs = [
>      cmake
>      ninja
> +    git

done
