From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] m1ddc: init at 1.2.0
Date: Thu, 09 May 2024 17:42:11 +0000
Message-ID: <310288.rc1595776613@nixpkgs.nixlore.dev>
In-Reply-To: <310288.patch.2e89aba14432@nixpkgs.nixlore.dev>
References: <310288@nixpkgs.nixlore.dev> <310288.patch.2e89aba14432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310288#discussion_r1595776613
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/m1/m1ddc/package.nix b/pkgs/by-name/m1/m1ddc/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp m1ddc $out/bin
> +  '';
> +
> +  meta = with lib; {

Remove `with lib;` See https://github.com/NixOS/nixpkgs/issues/208242
