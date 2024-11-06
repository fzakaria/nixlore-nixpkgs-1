From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qpakman: init at unstable-2024-03-07
Date: Wed, 06 Nov 2024 18:16:09 +0000
Message-ID: <301876.rc1831509470@nixpkgs.nixlore.dev>
In-Reply-To: <301876.patch.1a4ea448cc7b@nixpkgs.nixlore.dev>
References: <301876@nixpkgs.nixlore.dev> <301876.patch.1a4ea448cc7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301876#discussion_r1831509470
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qp/qpakman/package.nix b/pkgs/by-name/qp/qpakman/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    zlib
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/fhomolka/qpakman";
> +    description = "command-line tool for managing PAK and WAD files from QuakeI/II & Hexen II";
> +    license = licenses.gpl2Plus;
> +    maintainers = [ ];

New packages must have a maintainer.
