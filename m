From: "ImBearChild" <ImBearChild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clash-meta: rename to mihomo
Date: Sat, 02 Dec 2023 13:39:50 +0000
Message-ID: <271658.rc1412801558@nixpkgs.nixlore.dev>
In-Reply-To: <271658.rc1412795733@nixpkgs.nixlore.dev>
References: <271658@nixpkgs.nixlore.dev> <271658.rc1412795733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271658#discussion_r1412801558
X-GitHub-Login: ImBearChild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mihomo/default.nix b/pkgs/tools/networking/mihomo/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  # network required
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = ''
> +      A simple Python Pydantic model for Honkai: Star Rail parsed data from the Mihomo API

I think a clear description is needed here to inform users searching on search.nixos.org about this package.
