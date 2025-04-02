From: "dolphinau" <dolphinau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeref: init at 0.3.3
Date: Wed, 02 Apr 2025 09:10:15 +0000
Message-ID: <324581.rc2024419476@nixpkgs.nixlore.dev>
In-Reply-To: <324581.rc1968002692@nixpkgs.nixlore.dev>
References: <324581@nixpkgs.nixlore.dev> <324581.rc1968002692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324581#discussion_r2024419476
X-GitHub-Login: dolphinau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rectangle-packer/default.nix b/pkgs/development/python-modules/rectangle-packer/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "rectangle-packer";
> +  version = "2.0.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;

Version 2.0.4 released @wchresta !
