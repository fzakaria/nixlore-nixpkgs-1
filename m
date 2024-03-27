From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scion-bootstrapper: init at 0.0.7
Date: Wed, 27 Mar 2024 19:40:01 +0000
Message-ID: <299479.rc1541925447@nixpkgs.nixlore.dev>
In-Reply-To: <299479.patch.1e7a8ff63535@nixpkgs.nixlore.dev>
References: <299479@nixpkgs.nixlore.dev> <299479.patch.1e7a8ff63535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299479#discussion_r1541925447
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scion-bootstrapper/package.nix b/pkgs/by-name/sc/scion-bootstrapper/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  vendorHash = "sha256-X4bOIvNlyQoAWOd3L6suE64KnlCV6kuE1ieVecVYWOw=";
> +
> +  doCheck = false;
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  postInstall = ''
> +    mv $out/bin/bootstrapper $out/bin/scion-bootstrapper

Appreciate keeping the naming consistent with the other scion binaries
