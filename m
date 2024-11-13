From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gose: init at 0.8.0
Date: Wed, 13 Nov 2024 17:56:41 +0000
Message-ID: <354159.rc1840932319@nixpkgs.nixlore.dev>
In-Reply-To: <354159.rc1833984932@nixpkgs.nixlore.dev>
References: <354159@nixpkgs.nixlore.dev> <354159.rc1833984932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354159#discussion_r1840932319
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gose/package.nix b/pkgs/by-name/go/gose/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    };
> +  };
> +
> +  meta = {
> +    description = "GoSƐ: A terascale file-uploader";
> +    homepage = "https://github.com/stv0g/gose";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ stv0g ];

Fixed in 2a5231f8ed77
