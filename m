From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sofa: init at 24.12.00
Date: Wed, 09 Apr 2025 08:25:33 +0000
Message-ID: <389547.rc2034775524@nixpkgs.nixlore.dev>
In-Reply-To: <389547.patch.e971bd884c87@nixpkgs.nixlore.dev>
References: <389547@nixpkgs.nixlore.dev> <389547.patch.e971bd884c87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389547#discussion_r2034775524
X-GitHub-Login: GaetanLepage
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

Please add a link to the upstream PR/commit.
