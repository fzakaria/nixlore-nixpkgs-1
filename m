From: "benpye" <benpye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] display3d: init at 0.2.1
Date: Mon, 16 Dec 2024 18:44:58 +0000
Message-ID: <365657.rc1887328901@nixpkgs.nixlore.dev>
In-Reply-To: <365657.patch.c569f990dfab@nixpkgs.nixlore.dev>
References: <365657@nixpkgs.nixlore.dev> <365657.patch.c569f990dfab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365657#discussion_r1887328901
X-GitHub-Login: benpye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/display3d/package.nix b/pkgs/by-name/di/display3d/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchCrate {
> +    inherit pname version;
> +    hash = "sha256-H5mynKJ6LY1+Izl9JfQQnStdDr1Z2TlA2r7XAXNNgpA=";
> +  };
> +
> +  cargoHash = "sha256-vqjNgQ4xYduI3BczPnpNqFxNWkQhdBsCdLLAUIjxHic=";
> +
> +  meta = with lib; {

Avoid `with lib` as explained by #208242
