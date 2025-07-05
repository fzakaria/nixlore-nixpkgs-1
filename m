From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bongocat: init at 0.6.2
Date: Sat, 05 Jul 2025 01:26:06 +0000
Message-ID: <422358.rc2186340180@nixpkgs.nixlore.dev>
In-Reply-To: <422358.rc2184875660@nixpkgs.nixlore.dev>
References: <422358@nixpkgs.nixlore.dev> <422358.rc2184875660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422358#discussion_r2186340180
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

> Changing to postPatch will cause the build to fail

I'm very sorry, I may have made a mistake before and the replacement did not work. It can be built by using `postPatch` . btw, building tauri app is really time-consuming :(
