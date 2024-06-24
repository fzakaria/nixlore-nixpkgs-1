From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanovna-saver: Add qt6.qtwayland on Linux
Date: Mon, 24 Jun 2024 00:35:21 +0000
Message-ID: <322067.rc1650224051@nixpkgs.nixlore.dev>
In-Reply-To: <322067.patch.796f86d23dfe@nixpkgs.nixlore.dev>
References: <322067@nixpkgs.nixlore.dev> <322067.patch.796f86d23dfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322067#discussion_r1650224051
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/nanovna-saver/default.nix b/pkgs/applications/science/electronics/nanovna-saver/default.nix
> @@ -15,11 +16,13 @@ python3.pkgs.buildPythonApplication rec {
>      sha256 = "sha256-lL6n3hcsIbLmrRKPi/ckWW2XUAtmBqvMSplkWOF4VKQ=";
>    };
>  
> -   nativeBuildInputs = [
> +  nativeBuildInputs = [

Indentation fix; no functional change to `nativeBuildInputs`.

It doesn't strictly belong to this commit but I opted for opportunistically fixing it as well.
