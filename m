From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hawkmoth: init at version 0.21.0
Date: Thu, 06 Mar 2025 19:22:48 +0000
Message-ID: <385824.rc1983930984@nixpkgs.nixlore.dev>
In-Reply-To: <385824.rc1976465080@nixpkgs.nixlore.dev>
References: <385824@nixpkgs.nixlore.dev> <385824.rc1976465080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385824#discussion_r1983930984
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hawkmoth/default.nix b/pkgs/development/python-modules/hawkmoth/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  build-system = [ hatchling ];
> +
> +  dependencies = [
> +    sphinx
> +    libclang
> +  ];
> +

Added. It took some time to fix tests because they are actually broker in the 0.19.0 release as it fails to correctly locate include paths. Fixed with three patches from master.
