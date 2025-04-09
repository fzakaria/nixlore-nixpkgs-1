From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sofa: init at 24.12.00
Date: Wed, 09 Apr 2025 08:33:23 +0000
Message-ID: <389547.rc2034790726@nixpkgs.nixlore.dev>
In-Reply-To: <389547.rc2034775524@nixpkgs.nixlore.dev>
References: <389547@nixpkgs.nixlore.dev> <389547.rc2034775524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389547#discussion_r2034790726
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sofa/package.nix b/pkgs/by-name/so/sofa/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    repo = "sofa";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-LeFIM1RJjA2ynimjE8XngOQ8gR7BgqqTZBbDp0KXxs0=";
> +  };
> +
> +  patches = [
> +    # Include missing header for setw / setfill.
> +    # This was merged upstream and can be removed in next version

it is already the url, but I can add it
