From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.datamodel-code-generator: init at 0.26.5
Date: Mon, 20 Jan 2025 23:48:43 +0000
Message-ID: <375348.rc1922916646@nixpkgs.nixlore.dev>
In-Reply-To: <375348.rc1922912013@nixpkgs.nixlore.dev>
References: <375348@nixpkgs.nixlore.dev> <375348.rc1922912013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375348#discussion_r1922916646
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datamodel-code-generator/default.nix b/pkgs/development/python-modules/datamodel-code-generator/default.nix
> @@ -0,0 +1,86 @@
> +{
> +  argcomplete,
> +  black,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  freezegun,
> +  genson,

#335221
