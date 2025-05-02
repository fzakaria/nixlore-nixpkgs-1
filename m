From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.peek-nvim: build JS
Date: Fri, 02 May 2025 17:41:27 +0000
Message-ID: <403252.rc2071946261@nixpkgs.nixlore.dev>
In-Reply-To: <403252.patch.4a0173a73689@nixpkgs.nixlore.dev>
References: <403252@nixpkgs.nixlore.dev> <403252.patch.4a0173a73689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403252#discussion_r2071946261
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -9,6 +9,7 @@
>    fetchpatch,
>    fetchurl,
>    neovimUtils,
> +  wrapNeovimUnstable,

```suggestion
```
Leftover from the removed example
