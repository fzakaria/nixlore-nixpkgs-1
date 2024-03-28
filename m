From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {hikari, wlroots_0_15}: remove
Date: Thu, 28 Mar 2024 11:29:28 +0000
Message-ID: <299724.rc1542748982@nixpkgs.nixlore.dev>
In-Reply-To: <299724.patch.2d23affa03e8@nixpkgs.nixlore.dev>
References: <299724@nixpkgs.nixlore.dev> <299724.patch.2d23affa03e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299724#discussion_r1542748982
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
> @@ -1,7 +1,6 @@
>  { lib
>  , stdenv
>  , fetchFromGitLab
> -, fetchpatch

Has nothing to do with the removal of wlroot 0.15， but `fetchpatch` is not used now
