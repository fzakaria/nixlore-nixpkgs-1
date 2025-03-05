From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflared: add option for cert.pem and use dynamic user
Date: Wed, 05 Mar 2025 12:04:45 +0000
Message-ID: <383499.rc1981277015@nixpkgs.nixlore.dev>
In-Reply-To: <383499.rc1979593030@nixpkgs.nixlore.dev>
References: <383499@nixpkgs.nixlore.dev> <383499.rc1979593030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383499#discussion_r1981277015
X-GitHub-Login: pta2002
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

done
