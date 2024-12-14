From: "jakub-pravda" <jakub-pravda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadow-launcher: init at 9.9.10132
Date: Sat, 14 Dec 2024 09:33:58 +0000
Message-ID: <365034.rc1884997104@nixpkgs.nixlore.dev>
In-Reply-To: <365034.rc1884647280@nixpkgs.nixlore.dev>
References: <365034@nixpkgs.nixlore.dev> <365034.rc1884647280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365034#discussion_r1884997104
X-GitHub-Login: jakub-pravda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadow-pc/package.nix b/pkgs/by-name/sh/shadow-pc/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    xorg.libXau
> +    xorg.libXdmcp
> +  ];
> +  
> +  meta = with lib; {
> +    description = "Cloud Gaming Platform";
> +    longDescription = ''  
> +      Experience the power of cloud gaming with Shadow.tech.

Yeah, I copied the description from their website. Changed
