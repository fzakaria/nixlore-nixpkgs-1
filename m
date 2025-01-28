From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dinish: init at 4.005
Date: Tue, 28 Jan 2025 21:00:41 +0000
Message-ID: <371842.rc1932852129@nixpkgs.nixlore.dev>
In-Reply-To: <371842.patch.0cf0f7ca9fa7@nixpkgs.nixlore.dev>
References: <371842@nixpkgs.nixlore.dev> <371842.patch.0cf0f7ca9fa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371842#discussion_r1932852129
X-GitHub-Login: FliegendeWurst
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

The new update v4.005 states

> In addition, the toolchain was updated. As a side effect of that, DINish v4.005 only includes the variable font in TrueType and woff2 formats.

So I would suggest to install one of those formats too
