From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ksoloti: init at 1.0.12-8
Date: Thu, 24 Oct 2024 19:02:41 +0000
Message-ID: <319591.rc1815570381@nixpkgs.nixlore.dev>
In-Reply-To: <319591.patch.ea615cc6ccb3@nixpkgs.nixlore.dev>
References: <319591@nixpkgs.nixlore.dev> <319591.patch.ea615cc6ccb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319591#discussion_r1815570381
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ks/ksoloti/package.nix b/pkgs/by-name/ks/ksoloti/package.nix
> @@ -0,0 +1,203 @@
> [...]
> +      desktopName = "Ksoloti";
> +      comment = meta.description;
> +      categories = [ "Audio" "AudioVideo" ];
> +      startupWMClass = "ksoloti";
> +    })
> +  ];
> +
> +  meta = with lib; {

Please try to avoid `with lib`.

See here why: https://nix.dev/guides/best-practices.html#with-scopes
