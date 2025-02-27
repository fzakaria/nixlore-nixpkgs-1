From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sc-controller: 0.4.8.21 -> 0.5.0
Date: Thu, 27 Feb 2025 22:51:53 +0000
Message-ID: <385590.rc1974454738@nixpkgs.nixlore.dev>
In-Reply-To: <385590.patch.bcd12f578bab@nixpkgs.nixlore.dev>
References: <385590@nixpkgs.nixlore.dev> <385590.patch.bcd12f578bab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385590#discussion_r1974454738
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ioctl-opt/default.nix b/pkgs/development/python-modules/ioctl-opt/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  pythonImportsCheck = [ "ioctl_opt" ];
> +
> +  meta = {
> +    description = "Pythonified linux asm-generic/ioctl.h";

I guess you can add me as a maintainer since it's a new dependency.
