From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cunicu: init at 0.5.53
Date: Fri, 08 Nov 2024 09:23:49 +0000
Message-ID: <354164.rc1833999123@nixpkgs.nixlore.dev>
In-Reply-To: <354164.patch.1b6ddea547bb@nixpkgs.nixlore.dev>
References: <354164@nixpkgs.nixlore.dev> <354164.patch.1b6ddea547bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354164#discussion_r1833999123
X-GitHub-Login: Aleksanaa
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

But are they needed for the functionality?
