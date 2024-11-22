From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slimevr, slimevr-server: init at 0.13.2
Date: Fri, 22 Nov 2024 05:51:23 +0000
Message-ID: <356873.rc1853322433@nixpkgs.nixlore.dev>
In-Reply-To: <356873.patch.4b80c986dc33@nixpkgs.nixlore.dev>
References: <356873@nixpkgs.nixlore.dev> <356873.patch.4b80c986dc33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356873#discussion_r1853322433
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slimevr-server/package.nix b/pkgs/by-name/sl/slimevr-server/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +      ]
> +    }'";
> +in
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "slimevr-server";
> +
> +  inherit (slimevr.passthru)

src and version are not passthru attributes
