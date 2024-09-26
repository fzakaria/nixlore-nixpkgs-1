From: "HannahMR" <HannahMR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightning-terminal: init at 0.12.4-alpha
Date: Thu, 26 Sep 2024 19:03:19 +0000
Message-ID: <302886.rc1777604392@nixpkgs.nixlore.dev>
In-Reply-To: <302886.rc1649217146@nixpkgs.nixlore.dev>
References: <302886@nixpkgs.nixlore.dev> <302886.rc1649217146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302886#discussion_r1777604392
X-GitHub-Login: HannahMR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lightning-terminal/default.nix b/pkgs/applications/blockchains/lightning-terminal/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  tags = [
> +    "litd" "autopilotrpc" "signrpc"
> +    "walletrpc" "chainrpc" "invoicesrpc"
> +    "watchtowerrpc" "neutrinorpc" "peersrpc"
> +  ];
> +
> +  postInstall = ''
> +    cp -r $out/bin/* $out/

Its moving final binaries to the correct folder.
