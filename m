From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadow-launcher: init at 9.9.10132
Date: Fri, 13 Dec 2024 23:29:15 +0000
Message-ID: <365034.rc1884647280@nixpkgs.nixlore.dev>
In-Reply-To: <365034.r2503386461@nixpkgs.nixlore.dev>
References: <365034@nixpkgs.nixlore.dev> <365034.r2503386461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365034#discussion_r1884647280
X-GitHub-Login: steeleduncan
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

This reads a lot like marketing copy, and isn't particularly clear. Could the description be lengthened with a bit more detail, and then the long description dropped?
