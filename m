From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: migrate to by-name, update top-level paths to by-name, update OWNERS file
Date: Sun, 06 Dec 2026 22:41:45 +0000
Message-ID: <598375.rc4819246088@nixpkgs.nixlore.dev>
In-Reply-To: <598375.patch.36427361a17d@nixpkgs.nixlore.dev>
References: <598375@nixpkgs.nixlore.dev> <598375.patch.36427361a17d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598375#discussion_r4819246088
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206224145.NSUbFw-r8c71SdWF4UAPN5lh53XM98Xr_59lLf-WVz4@z>

> diff --git a/pkgs/by-name/ne/neovim/build-neovim-plugin.nix b/pkgs/by-name/ne/neovim/build-neovim-plugin.nix
> @@ -1,9 +1,11 @@
>  {
>    lib,
>    lua,

```suggestion
```
