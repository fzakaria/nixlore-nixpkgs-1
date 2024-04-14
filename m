From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livi: init at 0.0.6
Date: Sun, 14 Apr 2024 09:55:39 +0000
Message-ID: <295711.rc1564599790@nixpkgs.nixlore.dev>
In-Reply-To: <295711.rc1564501207@nixpkgs.nixlore.dev>
References: <295711@nixpkgs.nixlore.dev> <295711.rc1564501207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295711#discussion_r1564599790
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/livi/package.nix b/pkgs/by-name/li/livi/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    meson
> +    ninja
> +    pkg-config
> +    wrapGAppsHook4
> +    gst_all_1.gstreamer
> +    gst_all_1.gst-plugins-base
> +    gst_all_1.gst-plugins-bad
> +    gst_all_1.gst-plugins-good

Oh. I miss interpreted the previous review and instead of moving the last line, I moved the whole highlighted section into `nativeBuildInput`. I'll fix this.
How do you know which packages should get into `buildInputs`?
