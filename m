From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishy: init at 0.2.1
Date: Thu, 19 Dec 2024 23:21:18 +0000
Message-ID: <366546.rc1893255421@nixpkgs.nixlore.dev>
In-Reply-To: <366546.patch.52653625a7d7@nixpkgs.nixlore.dev>
References: <366546@nixpkgs.nixlore.dev> <366546.patch.52653625a7d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366546#discussion_r1893255421
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fishy/package.nix b/pkgs/by-name/fi/fishy/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  cargoHash = "sha256-4CzchWX7pd3IOTGMZj24zgJVelaYKOnKyCxGpwsCTMI=";
> +
> +  OPENSSL_NO_VENDOR = 1;
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl ];
> +
> +  meta = with lib; {

`with lib` is deprecated: #208242
