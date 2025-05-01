From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fastfetch: additional feature flags; fastfetchMinimal: init at 2.42.0
Date: Thu, 01 May 2025 11:03:07 +0000
Message-ID: <403209.rc2070156290@nixpkgs.nixlore.dev>
In-Reply-To: <403209.rc2070006561@nixpkgs.nixlore.dev>
References: <403209@nixpkgs.nixlore.dev> <403209.rc2070006561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403209#discussion_r2070156290
X-GitHub-Login: khaneliman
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

Yeah I like that more. Will change when I get back to my computer
