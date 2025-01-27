From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add-determinism: init at 0.5.0
Date: Mon, 27 Jan 2025 13:56:06 +0000
Message-ID: <376957.rc1930569593@nixpkgs.nixlore.dev>
In-Reply-To: <376957.patch.845471603aee@nixpkgs.nixlore.dev>
References: <376957@nixpkgs.nixlore.dev> <376957.patch.845471603aee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376957#discussion_r1930569593
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/add-determinism/package.nix b/pkgs/by-name/ad/add-determinism/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "add-determinism";
> +  version = "unstable-2024-12-22";
> +
> +  src = fetchFromGitHub {
> +    owner = "keszybz";
> +    repo = "add-determinism";
> +    rev = "83471a784b4a3ff5576891175331a097a1fab90e";

Can we use a versioned rev?
