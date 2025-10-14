From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmms: 1.2.2 -> 0-unstable-2025-01-28
Date: Tue, 14 Oct 2025 18:52:30 +0000
Message-ID: <377643.rc2430131042@nixpkgs.nixlore.dev>
In-Reply-To: <377643.patch.1e6acfb058a0@nixpkgs.nixlore.dev>
References: <377643@nixpkgs.nixlore.dev> <377643.patch.1e6acfb058a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377643#discussion_r2430131042
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmms/package.nix b/pkgs/by-name/lm/lmms/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +      portaudio
> +      sndio
> +      suil
> +      winePackage
> +    ];
> +
> +  patches = lib.optionals withOptionals [
> +    (substitute {

isn't `replaceVars` preferred over substitute?
