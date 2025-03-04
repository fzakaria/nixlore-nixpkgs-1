From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflared: add option for cert.pem and use dynamic user
Date: Tue, 04 Mar 2025 14:37:35 +0000
Message-ID: <383499.rc1979593030@nixpkgs.nixlore.dev>
In-Reply-To: <383499.patch.4f644e0b317f@nixpkgs.nixlore.dev>
References: <383499@nixpkgs.nixlore.dev> <383499.patch.4f644e0b317f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383499#discussion_r1979593030
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
> @@ -144,22 +144,48 @@ let
> [...]
> +      ]
> +      ''
> +        Cloudflared now uses a dynamic user, and this option no longer has any effect.
> +
> +        If the group is still necessary, please define it manually using users.groups.cloudflared.
> +      ''
> +    )
> +  ];

Please create doc nothing this breaking change.
