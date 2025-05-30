From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] microsoft-edge: re-init at 137.0.3296.68
Date: Fri, 30 May 2025 10:31:13 +0000
Message-ID: <411663.rc2115625396@nixpkgs.nixlore.dev>
In-Reply-To: <411663.rc2114799678@nixpkgs.nixlore.dev>
References: <411663@nixpkgs.nixlore.dev> <411663.rc2114799678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411663#discussion_r2115625396
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
> @@ -0,0 +1,298 @@
> [...]
> +    ++ lib.optionals pulseSupport [ libpulseaudio ]
> +    ++ lib.optionals libvaSupport [ libva ]
> +    ++ [
> +      gtk3
> +      gtk4
> +      qt6.qtbase
> +      qt6.qtwayland
> +    ];

yeah did that just now, good point
