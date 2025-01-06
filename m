From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wxSVG: move to pkgs/by-name, use new apple sdk pattern
Date: Mon, 06 Jan 2025 09:37:11 +0000
Message-ID: <370933.rc1903921654@nixpkgs.nixlore.dev>
In-Reply-To: <370933.rc1903472672@nixpkgs.nixlore.dev>
References: <370933@nixpkgs.nixlore.dev> <370933.rc1903472672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370933#discussion_r1903921654
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wx/wxSVG/package.nix b/pkgs/by-name/wx/wxSVG/package.nix
> @@ -40,8 +36,8 @@ stdenv.mkDerivation rec {
> [...]
>      libexif
>      pango
> -    wxGTK
> -  ] ++ lib.optional stdenv.hostPlatform.isDarwin Cocoa;
> +    wxGTK32
> +  ];
>  
>    enableParallelBuilding = true;

Done.
