From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mealie: 2.6.0 -> 2.7.1
Date: Sun, 09 Mar 2025 13:28:03 +0000
Message-ID: <387327.rc1986323695@nixpkgs.nixlore.dev>
In-Reply-To: <387327.patch.034a3c9835c1@nixpkgs.nixlore.dev>
References: <387327@nixpkgs.nixlore.dev> <387327.patch.034a3c9835c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387327#discussion_r1986323695
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -55,11 +56,6 @@ pythonpkgs.buildPythonApplication rec {
>  
>    pythonRelaxDeps = true;
>  
> -  patches = [
> -      # compatibility with openai 1.63.0
> -      ./0000_openai_1.63.0.patch

Please also delete the patch file, not just the mention here
