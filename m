From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.ruamel-yaml: some improvements
Date: Mon, 07 Jul 2025 16:41:51 +0000
Message-ID: <421313.rc2190607201@nixpkgs.nixlore.dev>
In-Reply-To: <421313.rc2190475098@nixpkgs.nixlore.dev>
References: <421313@nixpkgs.nixlore.dev> <421313.rc2190475098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421313#discussion_r2190607201
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15786,6 +15786,8 @@ self: super: with self; {
>  
>    ruamel-yaml-string = callPackage ../development/python-modules/ruamel-yaml-string { };
>  
> +  ruamel-yaml_0_17_21 = callPackage ../development/python-modules/ruamel-yaml/version_0_17_21.nix { };

Nope! There's actually a breaking change between 0.17.21 and 0.17.22
