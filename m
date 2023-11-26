From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prusa-slicer: 2.6.1 -> 2.7.0
Date: Sun, 26 Nov 2023 19:06:11 +0000
Message-ID: <269758.rc1405461250@nixpkgs.nixlore.dev>
In-Reply-To: <269758.rc1405184680@nixpkgs.nixlore.dev>
References: <269758@nixpkgs.nixlore.dev> <269758.rc1405184680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269758#discussion_r1405461250
X-GitHub-Login: mkg20001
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

what's the resolution? setting it to agpl3Only?
