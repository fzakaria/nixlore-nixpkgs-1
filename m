From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bulk_extractor: init at 2.0.6
Date: Mon, 22 Jan 2024 01:08:05 +0000
Message-ID: <277945.rc1461250145@nixpkgs.nixlore.dev>
In-Reply-To: <277945.rc1461249034@nixpkgs.nixlore.dev>
References: <277945@nixpkgs.nixlore.dev> <277945.rc1461249034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277945#discussion_r1461250145
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bulk_extractor/package.nix b/pkgs/by-name/bu/bulk_extractor/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    license = with licenses; [
> +      mit
> +      cpl10
> +      gpl3Only
> +      lgpl21Only
> +      lgpl3Only
> +      openssl
> +    ];

@h7x4 applied your change.
