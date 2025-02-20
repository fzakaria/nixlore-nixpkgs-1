From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] garmindb: init at 3.6.3
Date: Thu, 20 Feb 2025 19:24:32 +0000
Message-ID: <383553.rc1964212570@nixpkgs.nixlore.dev>
In-Reply-To: <383553.patch.d9628b894fe6@nixpkgs.nixlore.dev>
References: <383553@nixpkgs.nixlore.dev> <383553.patch.d9628b894fe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383553#discussion_r1964212570
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/garmindb/package.nix b/pkgs/by-name/ga/garmindb/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    "tcxfile"
> +    "idbutils"
> +  ];
> +
> +  meta = {
> +    description = "Download and parse data from Garmin Connect or a Garmin watch";
> +    homepage = "https://github.com/tcgoetz/GarminDB";
> +    license = lib.licenses.gpl2;

Only `gpl2Only` or `gpl2Plus` should be used
