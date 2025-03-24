From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-go: 0.22.1 -> 0.25.0
Date: Mon, 24 Mar 2025 22:18:00 +0000
Message-ID: <392288.rc2010998597@nixpkgs.nixlore.dev>
In-Reply-To: <392288.patch.00a3a62a70f6@nixpkgs.nixlore.dev>
References: <392288@nixpkgs.nixlore.dev> <392288.patch.00a3a62a70f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392288#discussion_r2010998597
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich-go/package.nix b/pkgs/by-name/im/immich-go/package.nix
> @@ -31,20 +31,25 @@ buildGoModule rec {
>      '';
>    };
>  
> -  vendorHash = "sha256-jED1K2zHv60zxMY4P7Z739uzf7PtlsnvZyStOSLKi4M=";
> +  vendorHash = "sha256-tWpWeqKyXT7bZPE3kpBE15iVQB4zZOsaWEKZ6H8Cwug=";
>  
>    # options used by upstream:
>    # https://github.com/simulot/immich-go/blob/0.13.2/.goreleaser.yaml

link should be updated
