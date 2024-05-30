From: "dixslyf" <dixslyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-cursors: 0.2.0 -> 0.2.1
Date: Thu, 30 May 2024 07:46:40 +0000
Message-ID: <315310.rc1620168175@nixpkgs.nixlore.dev>
In-Reply-To: <315310.patch.914a9ca2c8a0@nixpkgs.nixlore.dev>
References: <315310@nixpkgs.nixlore.dev> <315310.patch.914a9ca2c8a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315310#discussion_r1620168175
X-GitHub-Login: dixslyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-cursors/package.nix b/pkgs/by-name/ca/catppuccin-cursors/package.nix
> @@ -1,36 +1,47 @@
>  { lib
>  , stdenvNoCC
>  , fetchFromGitHub
> -, unzip
> +, inkscape
> +, just
> +, xorg

```suggestion
, xcursorgen
```

I believe we can bring in `xcursorgen` directly.
