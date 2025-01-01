From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capypdf: init at 0.14.0
Date: Wed, 01 Jan 2025 19:49:37 +0000
Message-ID: <368446.rc1900452417@nixpkgs.nixlore.dev>
In-Reply-To: <368446.rc1900417362@nixpkgs.nixlore.dev>
References: <368446@nixpkgs.nixlore.dev> <368446.rc1900417362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368446#discussion_r1900452417
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/capypdf/package.nix b/pkgs/by-name/ca/capypdf/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    libpng
> +    libjpeg
> +    libtiff
> +    zlib
> +  ];
> +
> +  meta = {
> +    description = "A fully color managed PDF generation library";

Done, thanks.
