From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: 0.1.3 -> 0.1.4
Date: Sat, 30 Mar 2024 20:10:39 +0000
Message-ID: <300306.rc1545490356@nixpkgs.nixlore.dev>
In-Reply-To: <300306.patch.8a08f8dd5907@nixpkgs.nixlore.dev>
References: <300306@nixpkgs.nixlore.dev> <300306.patch.8a08f8dd5907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300306#discussion_r1545490356
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
> @@ -16,32 +16,25 @@
> [...]
> -  patches = [
> -    (fetchpatch {
> -      name = "revert-viewporter.patch";
> -      url = "https://github.com/YaLTeR/niri/commit/40cec34aa4a7f99ab12b30cba1a0ee83a706a413.patch";
> -      hash = "sha256-3fg8v0eotfjUQY6EVFEPK5BBIBrr6vQpXbjDcsw2E8Q=";
> -    })
> -  ];
> +  patches = [];

```suggestion
```
