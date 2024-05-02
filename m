From: "Sail0rd" <Sail0rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt: init at v0.4.2
Date: Thu, 02 May 2024 12:56:36 +0000
Message-ID: <308015.rc1587593039@nixpkgs.nixlore.dev>
In-Reply-To: <308015.rc1587113965@nixpkgs.nixlore.dev>
References: <308015@nixpkgs.nixlore.dev> <308015.rc1587113965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308015#discussion_r1587593039
X-GitHub-Login: Sail0rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt/package.nix b/pkgs/by-name/tt/tt/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-vKh19xYBeNqvVFilvA7NeQ34RM5VnwDs+Hu/pe3J0y4=";
> +  };
> +
> +  vendorHash = "sha256-edY2CcZXOIed0+7IA8kr4lAfuSJx/nHtmc734XzT4z4=";
> +
> +  postInstall = ''
> +    mv $out/bin/src $out/bin/tt

Really helpful, thanks for the explanation.
