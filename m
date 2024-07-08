From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pcsx2: rework
Date: Mon, 08 Jul 2024 15:23:07 +0000
Message-ID: <325562.rc1668845708@nixpkgs.nixlore.dev>
In-Reply-To: <325562.patch.f27707080129@nixpkgs.nixlore.dev>
References: <325562@nixpkgs.nixlore.dev> <325562.patch.f27707080129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325562#discussion_r1668845708
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsx2/package.nix b/pkgs/by-name/pc/pcsx2/package.nix
> @@ -1,39 +1,158 @@
> [...]
> +    shaderc-patched
> +    soundtouch
> +    vulkan-headers
> +    wayland
> +    zstd
> +  ] ++ cubeb.passthru.backendLibs;
> +
> +  installPhase = ''

installPhase hooks are missing
