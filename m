From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eduvpn-client: init at 4.2.0
Date: Sat, 06 Jan 2024 15:01:41 +0000
Message-ID: <278944.rc1443781989@nixpkgs.nixlore.dev>
In-Reply-To: <278944@nixpkgs.nixlore.dev>
References: <278944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278944#discussion_r1443781989
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libeduvpn-common/default.nix b/pkgs/development/libraries/libeduvpn-common/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    hash = "sha256-CqpOgvGGD6pW03fvKUzgoeCz6YgnzuYK2u5Zbw+/Ks4=";
> +  };
> +
> +  vendorHash = null;
> +
> +  buildInputs = [ gcc ];
> +
> +  nativeBuildInputs = [ pkg-config ];

see above
