From: "v-ji" <v-ji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dinish: init at 4.005
Date: Wed, 29 Jan 2025 16:13:14 +0000
Message-ID: <371842.rc1934180200@nixpkgs.nixlore.dev>
In-Reply-To: <371842.rc1932852129@nixpkgs.nixlore.dev>
References: <371842@nixpkgs.nixlore.dev> <371842.rc1932852129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371842#discussion_r1934180200
X-GitHub-Login: v-ji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dinish/package.nix b/pkgs/by-name/di/dinish/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    stripRoot = false;
> +    hash = "sha256-u3K7U4lPyFVXWsD9snIgNmXiUljMTnHAkF2tdnCiigc=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm644 *.otf -t $out/share/fonts/opentype

Thank you for your feedback! I have changed the package to use the TTF version entirely, as it now seems to be the most comprehensive release format.
