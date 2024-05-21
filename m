From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgbrd-grabber: 7.10.0 -> 7.12.2
Date: Tue, 21 May 2024 22:16:19 +0000
Message-ID: <312447.rc1609008784@nixpkgs.nixlore.dev>
In-Reply-To: <312447.rc1609003971@nixpkgs.nixlore.dev>
References: <312447@nixpkgs.nixlore.dev> <312447.rc1609003971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312447#discussion_r1609008784
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imgbrd-grabber/package.nix b/pkgs/by-name/im/imgbrd-grabber/package.nix
> @@ -1,77 +1,72 @@
> [...]
> +    with qt6;
> +    [
> +      qtbase
> +      qtdeclarative
> +      qttools
> +      qtnetworkauth
> +      qtmultimedia
> +    ]

Applied suggestion. Let me know if there are other changes to make
