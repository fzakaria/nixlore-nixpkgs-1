From: "FabianRig" <FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labelle: 1.2.3 --> 1.3.2
Date: Mon, 25 Nov 2024 07:22:48 +0000
Message-ID: <358571.rc1855964862@nixpkgs.nixlore.dev>
In-Reply-To: <358571.rc1855802120@nixpkgs.nixlore.dev>
References: <358571@nixpkgs.nixlore.dev> <358571.rc1855802120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358571#discussion_r1855964862
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labelle/package.nix b/pkgs/by-name/la/labelle/package.nix
> @@ -33,6 +33,7 @@ python3Packages.buildPythonApplication rec {
>  
>    propagatedBuildInputs = with python3Packages; [
>      darkdetect
> +    hatch-fancy-pypi-readme

Done! Thank you for your review.
