From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimpPlugins.gap: patch ffmpeg to avoid asm error
Date: Mon, 18 Mar 2024 07:49:40 +0000
Message-ID: <295257.rc1528006404@nixpkgs.nixlore.dev>
In-Reply-To: <295257.rc1527627770@nixpkgs.nixlore.dev>
References: <295257@nixpkgs.nixlore.dev> <295257.rc1527627770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295257#discussion_r1528006404
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
> @@ -123,6 +123,23 @@ in
>  
>      nativeBuildInputs = with pkgs; [autoreconfHook];
>  
> +    postUnpack = ''

I haven't tried yet. The version that's being used by gap is more than a decade old

Edit: I also thought we should add at least a handful of ffmpeg CVEs to this package because of that :/
