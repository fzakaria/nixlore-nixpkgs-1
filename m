From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: improve scalability - reduce superfluous unit activations
Date: Fri, 08 Aug 2025 11:47:32 +0000
Message-ID: <422076.rc2262731080@nixpkgs.nixlore.dev>
In-Reply-To: <422076.rc2251277305@nixpkgs.nixlore.dev>
References: <422076@nixpkgs.nixlore.dev> <422076.rc2251277305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422076#discussion_r2262731080
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -210,7 +185,8 @@ let
>          StateDirectory = [ "acme/.minica" ];
>          BindPaths = "/var/lib/acme/.minica:/tmp/ca";
>        };
> -    })
> +    }

Agree
