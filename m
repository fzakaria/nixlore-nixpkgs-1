From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimpPlugins.gap: patch ffmpeg to avoid asm error
Date: Sun, 17 Mar 2024 22:24:21 +0000
Message-ID: <295257.rc1527627770@nixpkgs.nixlore.dev>
In-Reply-To: <295257.patch.26013573a799@nixpkgs.nixlore.dev>
References: <295257@nixpkgs.nixlore.dev> <295257.patch.26013573a799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295257#discussion_r1527627770
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
> @@ -123,6 +123,23 @@ in
>  
>      nativeBuildInputs = with pkgs; [autoreconfHook];
>  
> +    postUnpack = ''

Can't we unvendor ffmpeg?
