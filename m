From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pcsx2: rework
Date: Wed, 10 Jul 2024 03:44:41 +0000
Message-ID: <325562.rc1671571453@nixpkgs.nixlore.dev>
In-Reply-To: <325562.rc1668845708@nixpkgs.nixlore.dev>
References: <325562@nixpkgs.nixlore.dev> <325562.rc1668845708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325562#discussion_r1671571453
X-GitHub-Login: AndersonTorres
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

Now the code is fixed!
