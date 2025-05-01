From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fastfetch: additional feature flags; fastfetchMinimal: init at 2.42.0
Date: Thu, 01 May 2025 08:53:56 +0000
Message-ID: <403209.rc2070006561@nixpkgs.nixlore.dev>
In-Reply-To: <403209@nixpkgs.nixlore.dev>
References: <403209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403209#discussion_r2070006561
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1868,6 +1868,19 @@ with pkgs;
> [...]
> +    imageSupport = false;
> +    openclSupport = false;
> +    rpmSupport = false;
> +    sqliteSupport = false;
> +    vulkanSupport = false;
> +    waylandSupport = false;
> +    x11Support = false;
> +  };

NIT: Instead of crowding `all-packages.nix` maybe you could do something similar to `fishMinimal` https://github.com/NixOS/nixpkgs/pull/387070
