From: "Adamcake" <Adamcake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bolt-launcher: init at 0.9.0
Date: Thu, 05 Dec 2024 15:15:27 +0000
Message-ID: <338470.rc1871567504@nixpkgs.nixlore.dev>
In-Reply-To: <338470.rc1870286253@nixpkgs.nixlore.dev>
References: <338470@nixpkgs.nixlore.dev> <338470.rc1870286253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338470#discussion_r1871567504
X-GitHub-Login: Adamcake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
> @@ -0,0 +1,177 @@
> [...]
> +      pango
> +      cairo
> +      gdk-pixbuf
> +      gtk2-x11
> +      libz
> +      libcap
> +      libsecret
> +      openssl_1_1

openssl 1.1 and libcrypto 1.1 are import dependencies of one of the games Bolt can launch. I made it an optdepend on AUR since not everyone wants to play that game. I did also notify Jagex that they need to update this and got an acknowledgement, but... well, don't hold your breath.
