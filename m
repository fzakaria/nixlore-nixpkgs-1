From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stunner: init at 0.0.8
Date: Wed, 05 Mar 2025 12:43:13 +0000
Message-ID: <387280.rc1981329733@nixpkgs.nixlore.dev>
In-Reply-To: <387280.patch.f88706fa0fa7@nixpkgs.nixlore.dev>
References: <387280@nixpkgs.nixlore.dev> <387280.patch.f88706fa0fa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387280#discussion_r1981329733
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stunner/package.nix b/pkgs/by-name/st/stunner/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +buildGoModule {
> +  pname = "stunner";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "jaxxstorm";
> +    repo = "stunner";
> +    rev = "v${version}";

Thanks, updated
