From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.odoorpc: init at 0.10.1
Date: Fri, 07 Feb 2025 12:55:40 +0000
Message-ID: <375506.rc1946485688@nixpkgs.nixlore.dev>
In-Reply-To: <375506.rc1942968993@nixpkgs.nixlore.dev>
References: <375506@nixpkgs.nixlore.dev> <375506.rc1942968993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375506#discussion_r1946485688
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/odoorpc/default.nix b/pkgs/development/python-modules/odoorpc/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "odoorpc";
> +  version = "0.10.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "OCA";
> +    repo = "odoorpc";
> +    rev = "v0.10.1";

Sorry, this is a tag... I don't understand what change do you expect here from my side. Could you be more specific please?
