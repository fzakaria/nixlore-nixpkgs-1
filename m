From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bongocat: init at 0.6.2
Date: Fri, 04 Jul 2025 10:17:58 +0000
Message-ID: <422358.rc2184957858@nixpkgs.nixlore.dev>
In-Reply-To: <422358.rc2184875660@nixpkgs.nixlore.dev>
References: <422358@nixpkgs.nixlore.dev> <422358.rc2184875660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422358#discussion_r2184957858
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bongocat/package.nix b/pkgs/by-name/bo/bongocat/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +    gtk3
> +    webkitgtk_4_1
> +    libayatana-appindicator
> +    cacert
> +    libXtst
> +  ];
> +
> +  patchPhase = ''

> then add `runHook prePatch` and `runHook postPatch`

yes, i think `src-tauri/tauri.conf.json` is used before preBuild
