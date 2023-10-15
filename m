From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krita: 5.1.5 -> 5.2.0
Date: Sun, 15 Oct 2023 04:06:05 +0000
Message-ID: <261138.rc1359754520@nixpkgs.nixlore.dev>
In-Reply-To: <261138.patch.7a40fdc288e6@nixpkgs.nixlore.dev>
References: <261138@nixpkgs.nixlore.dev> <261138.patch.7a40fdc288e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261138#discussion_r1359754520
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zu/zug/package.nix b/pkgs/by-name/zu/zug/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    "-Dzug_BUILD_TESTS=OFF"
> +    "-Dzug_BUILD_EXAMPLES=OFF"
> +  ];
> +  meta = with lib; {
> +    homepage    = "https://github.com/arximboldi/zug";
> +    description = "library for functional interactive c++ programs";
> +    maintainers = with maintainers; [ nek0 ];
> +    license     = licenses.lgpl3Plus;

This should be `boost` license (their .nix file has wrong license)
