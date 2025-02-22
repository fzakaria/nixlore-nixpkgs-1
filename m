From: "youwen5" <youwen5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop(aarch64-linux): 7.36.0 -> 7.46.0-1 from COPR
Date: Sat, 22 Feb 2025 07:09:20 +0000
Message-ID: <384032.rc1966461204@nixpkgs.nixlore.dev>
In-Reply-To: <384032.patch.bc560856f159@nixpkgs.nixlore.dev>
References: <384032@nixpkgs.nixlore.dev> <384032.patch.bc560856f159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384032#discussion_r1966461204
X-GitHub-Login: youwen5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/generic.nix b/pkgs/by-name/si/signal-desktop/generic.nix
> @@ -5,6 +5,8 @@
>    autoPatchelfHook,
>    noto-fonts-color-emoji,
>    dpkg,
> +  rpm,

See the comment about libarchive.
```suggestion
  libarchive,
```
