From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feather: init at 2.5.2
Date: Mon, 06 Nov 2023 11:24:12 +0000
Message-ID: <265694.rc1383163250@nixpkgs.nixlore.dev>
In-Reply-To: <265694.rc1382664876@nixpkgs.nixlore.dev>
References: <265694@nixpkgs.nixlore.dev> <265694.rc1382664876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265694#discussion_r1383163250
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feather/package.nix b/pkgs/by-name/fe/feather/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    "-DTOR_DIR=${tor}/bin"
> +    "-DTOR_VERSION=${tor.version}"
> +  ];
> +
> +  qtWrapperArgs = with qt6; [
> +    "--set QT_PLUGIN_PATH ${qtwayland}/${qtbase.qtPluginPrefix}"
> +    "--set QT_QPA_PLATFORM_PLUGIN_PATH ${qtwayland}/${qtbase.qtPluginPrefix}/platforms"
> +  ];

oh, weird, didn't work for me as far as I remember, I'll check again after work today
