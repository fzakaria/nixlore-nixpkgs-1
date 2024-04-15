From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nist-feed: init at 0-unstable-2024-01-20
Date: Mon, 15 Apr 2024 13:54:29 +0000
Message-ID: <284812.rc1565841072@nixpkgs.nixlore.dev>
In-Reply-To: <284812.rc1484662520@nixpkgs.nixlore.dev>
References: <284812@nixpkgs.nixlore.dev> <284812.rc1484662520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284812#discussion_r1565841072
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nist-feed/package.nix b/pkgs/by-name/ni/nist-feed/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    owner = "D3vil0p3r";
> +    repo = "NIST-Feed";
> +    rev = "775bd871490b680784a1855cdc1d4958a83a7866";
> +    hash = "sha256-OcVf766q7vELYkGOEzQMLS6zH8Nn96ibGP+6kizHN28=";
> +  };
> +
> +  patches = [
> +    ./cron.patch

should definitely have a comment explaining why it's needed and/or why it couldn't be upstreamed
