From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyotb: init at 2.1.0
Date: Sun, 30 Mar 2025 11:48:02 +0000
Message-ID: <394552.rc2020135667@nixpkgs.nixlore.dev>
In-Reply-To: <394552.rc2020113554@nixpkgs.nixlore.dev>
References: <394552@nixpkgs.nixlore.dev> <394552.rc2020113554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394552#discussion_r2020135667
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyotb/default.nix b/pkgs/development/python-modules/pyotb/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +    repo = "pyotb";
> +    tag = version;
> +    hash = "sha256-KomIMVx4jfsTSbGtoml9ON/82sHanOkp/mp1TiUaa2E=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +  ];

I have updated it.
