From: "Sail0rd" <Sail0rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt: init at v0.4.2
Date: Wed, 01 May 2024 11:46:21 +0000
Message-ID: <308015.rc1586222739@nixpkgs.nixlore.dev>
In-Reply-To: <308015.rc1585073646@nixpkgs.nixlore.dev>
References: <308015@nixpkgs.nixlore.dev> <308015.rc1585073646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308015#discussion_r1586222739
X-GitHub-Login: Sail0rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt/package.nix b/pkgs/by-name/tt/tt/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    hash = "sha256-oe0gegMINVmbw1UPvSy9G67D4amQTumlrgvb8H+Y4IM=";
> +  };
> +
> +  vendorHash = "sha256-iny0OKInHqoXzYcEtd4f0T/yty5/z3k3yFbDo5yazes=";
> +
> +  postInstall = ''
> +    mv $out/bin/src $out/bin/tt
> +  '';

can I have some guidance about how to do this ? I never did that and can't find how to do it properly for this package :sweat_smile:
