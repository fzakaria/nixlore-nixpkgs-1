From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] endlines: init at 1.9.2
Date: Thu, 30 Nov 2023 12:11:25 +0000
Message-ID: <271173.rc1410583509@nixpkgs.nixlore.dev>
In-Reply-To: <271173.patch.8f7b83c569e5@nixpkgs.nixlore.dev>
References: <271173@nixpkgs.nixlore.dev> <271173.patch.8f7b83c569e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271173#discussion_r1410583509
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/endlines/package.nix b/pkgs/by-name/en/endlines/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +      owner = "mdolidon";
> +      repo = "endlines";
> +      rev = version;
> +      sha256 = "sha256-M0IyY/WXR8qv9/qx5G0pG3EKqMoZAP3fJTZ6sSSMMyQ=";
> +    };
> +
> +    preInstall = ''
> +      sed -i "s@/usr/local@$out@g" Makefile

this should go in a patch phase
