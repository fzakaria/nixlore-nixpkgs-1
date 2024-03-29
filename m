From: "Assistant" <Assistant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flye: init at 2.9.3
Date: Fri, 29 Mar 2024 21:06:14 +0000
Message-ID: <299431.rc1544872057@nixpkgs.nixlore.dev>
In-Reply-To: <299431.rc1544867944@nixpkgs.nixlore.dev>
References: <299431@nixpkgs.nixlore.dev> <299431.rc1544867944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299431#discussion_r1544872057
X-GitHub-Login: Assistant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flye/package.nix b/pkgs/by-name/fl/flye/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  buildInputs = [
> +    zlib
> +    curl
> +    libdeflate
> +  ];
> +
> +  patches = [ ./aarch64-fix.patch ];

I considered that but since the patch only affects `aarch64` I figured simpler would be better. Is making it optional a better practice?
