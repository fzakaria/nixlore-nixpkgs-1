From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cunicu: init at 0.5.53
Date: Fri, 08 Nov 2024 20:23:19 +0000
Message-ID: <354164.rc1835021506@nixpkgs.nixlore.dev>
In-Reply-To: <354164.rc1833999123@nixpkgs.nixlore.dev>
References: <354164@nixpkgs.nixlore.dev> <354164.rc1833999123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354164#discussion_r1835021506
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cunicu/package.nix b/pkgs/by-name/cu/cunicu/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    protoc-gen-go-grpc
> +  ];
> +
> +  CGO_ENABLED = 0;
> +
> +  vendorHash = "sha256-OiLVdEf6fcGHx0k0xC5sZwhnK0FiLgfdkz2zNgBbcgY=";
> +
> +  # These packages contain networking dependent tests which fail in the sandbox

No the tests are not crucial for the functionality.
I am working on a NixOS test and corresponding NixOS module for cunicu (I am the upstream maintainer as well).
