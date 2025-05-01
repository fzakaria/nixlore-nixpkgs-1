From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wapiti: 3.2.2 -> 3.2.4
Date: Thu, 01 May 2025 21:13:26 +0000
Message-ID: <403435.rc2070815971@nixpkgs.nixlore.dev>
In-Reply-To: <403435.patch.e1d9f8daed0f@nixpkgs.nixlore.dev>
References: <403435@nixpkgs.nixlore.dev> <403435.patch.e1d9f8daed0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403435#discussion_r2070815971
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wapiti/package.nix b/pkgs/by-name/wa/wapiti/package.nix
> @@ -1,67 +1,85 @@
> [...]
> +    tld
> +    typing-extensions
> +    urwid
> +    yaswfp
> +    wapiti-arsenic
> +    wapiti-swagger
> +  ];
> +  # ++ httpx.optional-dependencies.brotli

keep ? or remove ?
