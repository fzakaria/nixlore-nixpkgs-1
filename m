From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Tue, 17 Jun 2025 18:37:55 +0000
Message-ID: <406725.rc2152928481@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2152928481
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,185 @@
> [...]
> +        });
> +      })
> +    ];
> +in
> +buildGoModule (finalAttrs: {
> +
> +  pname = "nordvpn";
> +  version = "3.20.2";

Might as well update this to merge in the current version of NordVPN for linux:
- 3e7dc8d1c39773d22ca413dcb55ec5af999af25e
- https://github.com/NordSecurity/nordvpn-linux/releases/tag/3.20.3
