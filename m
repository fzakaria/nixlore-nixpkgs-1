From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] av1an: init at 0.4.2
Date: Wed, 12 Jun 2024 21:31:35 +0000
Message-ID: <292948.rc1637121584@nixpkgs.nixlore.dev>
In-Reply-To: <292948.rc1621296167@nixpkgs.nixlore.dev>
References: <292948@nixpkgs.nixlore.dev> <292948.rc1621296167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292948#discussion_r1637121584
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/av1an/package.nix b/pkgs/by-name/av/av1an/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    #  package = av1an;
> +    #  inherit (av1an-unwrapped) version;
> +    #};
> +
> +    updateScript = nix-update-script { };
> +  };
> +
> +  inherit (av1an-unwrapped) meta;

> this still hasn't been addressed @getchoo

i don't think it's something that needs to be addressed; the meta attributes of these packages should never differ
