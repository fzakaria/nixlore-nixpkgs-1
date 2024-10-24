From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: move to buildPythonPackage
Date: Thu, 24 Oct 2024 16:05:40 +0000
Message-ID: <350654.rc1815310011@nixpkgs.nixlore.dev>
In-Reply-To: <350654.patch.6f3c4aabc11b@nixpkgs.nixlore.dev>
References: <350654@nixpkgs.nixlore.dev> <350654.patch.6f3c4aabc11b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350654#discussion_r1815310011
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13901,6 +13901,10 @@ self: super: with self; {
>  
>    rubymarshal = callPackage ../development/python-modules/rubymarshal { };
>  
> +  ruff = toPythonModule (pkgs.ruff.override {

I don't think we need the toPythonModule here if we are already using buildPythonPackage
