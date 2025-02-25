From: "redyf" <redyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaak: init at 2025.1.2
Date: Tue, 25 Feb 2025 02:41:23 +0000
Message-ID: <384648.rc1968736658@nixpkgs.nixlore.dev>
In-Reply-To: <384648.patch.26aa3f8c6e83@nixpkgs.nixlore.dev>
References: <384648@nixpkgs.nixlore.dev> <384648.patch.26aa3f8c6e83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384648#discussion_r1968736658
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +      x86_64-linux = {
> +        name = "${pname}_${version}_amd64";
> +        hash = "sha256-AkJwoG2rj65pQCno9qL8Tox9KYXAkZjLHRg5NBbe04M=";
> +      };
> +    }
> +    .${stdenv.system} or (throw "${stdenv.system} is unsupported.");
> +in
> +appimageTools.wrapType2 rec {

Thanks! I managed to apply the other changes but not this one, I'm not familiar with finalAttrs at all.
