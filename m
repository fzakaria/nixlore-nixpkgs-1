From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prusa-slicer: 2.6.1 -> 2.7.0
Date: Sat, 25 Nov 2023 18:14:41 +0000
Message-ID: <269758.rc1405192023@nixpkgs.nixlore.dev>
In-Reply-To: <269758.rc1405184680@nixpkgs.nixlore.dev>
References: <269758@nixpkgs.nixlore.dev> <269758.rc1405184680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269758#discussion_r1405192023
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libbgcode/package.nix b/pkgs/by-name/li/libbgcode/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    boost
> +    catch2
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/prusa3d/libbgcode";
> +    description = "Prusa Block & Binary G-code reader / writer / converter";
> +    license = licenses.agpl3;

Isn't that only for python bindings, which aren't built there? There is no other explicit mentions of license, so I assumed agpl-3-only (Same as prusa-slicer)
