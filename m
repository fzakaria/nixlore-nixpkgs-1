From: "dsalwasser" <dsalwasser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaminpar: init at 3.5.1
Date: Sat, 31 May 2025 07:14:38 +0000
Message-ID: <394871.rc2117451508@nixpkgs.nixlore.dev>
In-Reply-To: <394871.rc2117373369@nixpkgs.nixlore.dev>
References: <394871@nixpkgs.nixlore.dev> <394871.rc2117373369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394871#discussion_r2117451508
X-GitHub-Login: dsalwasser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kaminpar/package.nix b/pkgs/by-name/ka/kaminpar/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    hash = "sha256-1azBj1DSEb7b8u+S51Sncn6EVMgu+SuFJcK4QVVhRk4=";
> +  };
> +
> +  patches = [
> +    # require gtest to be preinstalled by default if building tests
> +    (fetchpatch2 {
> +      url = "https://github.com/KaHip/KaMinPar/commit/9cb9883eea076d11cffcf4b0d14bf1f4f95a00e4.patch?index=full";
> +      hash = "sha256-VUA+KHsbsoAPKuBa1wUONj5GTmfiDelrxZ7LeTNKQao=";

Fixed
