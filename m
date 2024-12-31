From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyphernetes: init at v0.17.0
Date: Tue, 31 Dec 2024 09:06:52 +0000
Message-ID: <369554.rc1899999670@nixpkgs.nixlore.dev>
In-Reply-To: <369554.patch.3ee1348f69e6@nixpkgs.nixlore.dev>
References: <369554@nixpkgs.nixlore.dev> <369554.patch.3ee1348f69e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369554#discussion_r1899999670
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyphernetes/package.nix b/pkgs/by-name/cy/cyphernetes/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    };
> +in
> +buildGoModule {
> +  inherit pname version;
> +  src = source;
> +  vendorHash = "sha256-DRzYgpHShZn+17R1Jj/arwAP5lyTpWelmwloUxT3n5Y=";
> +  subPackages = [ "cmd/cyphernetes" ];
> +  doCheck = false;

Explain why
