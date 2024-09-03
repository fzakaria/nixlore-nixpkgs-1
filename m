From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2t: init at 8.3.2
Date: Tue, 03 Sep 2024 07:07:46 +0000
Message-ID: <338794.rc1741538664@nixpkgs.nixlore.dev>
In-Reply-To: <338794.patch.ea0b776f716a@nixpkgs.nixlore.dev>
References: <338794@nixpkgs.nixlore.dev> <338794.patch.ea0b776f716a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338794#discussion_r1741538664
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/x2/x2t/package.nix b/pkgs/by-name/x2/x2t/package.nix
> @@ -0,0 +1,344 @@
> [...]
> +    # Not sure what's going on here...
> +    ./MsBinaryFile-pragma-regions.patch
> +    # Interestingly only seems to pop up when debug mode is enabled
> +    ./xlsx-missing-import.patch
> +  ];
> +
> +  nativeBuildInputs = [ pkg-config qt5.full ];
> +  buildInputs = [ gumbo boost libxml2.dev icu freetype.dev ];

(not all of these might be necessary anymore, to doublecheck)
