From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krita: wrap with plugins, krita-plugin-gmic init at 3.2.4.1
Date: Thu, 15 Feb 2024 07:04:44 +0000
Message-ID: <285177.rc1490507456@nixpkgs.nixlore.dev>
In-Reply-To: <285177.patch.d4bb486c8df4@nixpkgs.nixlore.dev>
References: <285177@nixpkgs.nixlore.dev> <285177.patch.d4bb486c8df4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285177#discussion_r1490507456
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krita-plugin-gmic/package.nix b/pkgs/by-name/kr/krita-plugin-gmic/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    # build krita's gmic instead of using the one from nixpkgs
> +    (lib.cmakeBool "ENABLE_SYSTEM_GMIC" false)
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/amyspark/gmic";
> +    description = "GMic plugin for Krita";
> +    license = lib.licenses.gpl3Plus;

Should this be `lib.licenses.cecill21` instead?
