From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parabolic: 2024.5.0 -> 2025.1.4
Date: Sun, 02 Feb 2025 07:36:54 +0000
Message-ID: <378350.rc1938424323@nixpkgs.nixlore.dev>
In-Reply-To: <378350.patch.40e2d8c24ed0@nixpkgs.nixlore.dev>
References: <378350@nixpkgs.nixlore.dev> <378350.patch.40e2d8c24ed0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378350#discussion_r1938424323
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parabolic/package.nix b/pkgs/by-name/pa/parabolic/package.nix
> @@ -1,77 +1,119 @@
> [...]
> +  libxmlxx5,
> +  blueprint-compiler,
> +  qt6,
> +  yt-dlp,
> +  ffmpeg,
> +  aria2,
> +  nix-update-script,
> +  useQtInterface ? false,

```suggestion
  uiPlatform ? "gnome",
```
I think it would be better to make this an enum, similar to how it's modeled in CMake. This will make the expression a bit less verbose, and more flexible in case any other UI platforms get added
