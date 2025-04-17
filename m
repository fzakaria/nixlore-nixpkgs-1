From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speed-cloudflare-cli: init at 2.0.3-unstable-2024-05-15
Date: Thu, 17 Apr 2025 08:50:35 +0000
Message-ID: <394982.rc2048525622@nixpkgs.nixlore.dev>
In-Reply-To: <394982.patch.f1d294b7d808@nixpkgs.nixlore.dev>
References: <394982@nixpkgs.nixlore.dev> <394982.patch.f1d294b7d808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394982#discussion_r2048525622
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speed-cloudflare-cli/package.nix b/pkgs/by-name/sp/speed-cloudflare-cli/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "speed-cloudflare-cli";
> +  version = "2.0.3-unstable-2024-05-15";
> +
> +  src = fetchFromGitHub {
> +    owner = "KNawm";
> +    repo = "speed-cloudflare-cli";
> +    rev = "dd301195e7def359a39cceeba16b1c0bedac8f5d";
> +    sha256 = "sha256-kxLeQUdJbkmApf5Af3Mgd3WvS3GhXXOIvA4gNB55TGM=";

nit: hash
