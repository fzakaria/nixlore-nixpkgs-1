From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin.libiconv: 50 -> 99 and move to pkgs/by-name
Date: Fri, 26 Apr 2024 15:30:19 +0000
Message-ID: <301354.rc1581199878@nixpkgs.nixlore.dev>
In-Reply-To: <301354.patch.c88b49062a8b@nixpkgs.nixlore.dev>
References: <301354@nixpkgs.nixlore.dev> <301354.patch.c88b49062a8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301354#discussion_r1581199878
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -969,7 +972,7 @@ in
>          sed serf sharutils sqlite subversion sysctl texinfo unzip which xz zstd
>  
>          # CF dependencies - don’t rebuild them.
> -        icu libiconv libxml2 zlib;
> +        icu libiconv libiconv-darwin libxml2 zlib;

Why is libiconv not equal to libiconv-darwin here? Is it because one is inherited from prevStage?
