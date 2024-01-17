From: "xbz-24" <xbz-24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dpp: init at 10.0.29
Date: Wed, 17 Jan 2024 03:13:55 +0000
Message-ID: <281320.rc1454457509@nixpkgs.nixlore.dev>
In-Reply-To: <281320.rc1453382219@nixpkgs.nixlore.dev>
References: <281320@nixpkgs.nixlore.dev> <281320.rc1453382219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281320#discussion_r1454457509
X-GitHub-Login: xbz-24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dpp/default.nix b/pkgs/development/libraries/dpp/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    repo = "DPP";
> +    rev = "v${version}";
> +    sha256 = "BJMg3MLSfb9x/2lPHITeI3SWwW1OZVUUMVltTWUcw9I=";
> +  };
> +
> +  nativeBuildInputs =  [
> +    cmake
> +    libopus

done
