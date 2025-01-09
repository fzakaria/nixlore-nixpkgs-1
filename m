From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: backport BaseDomain and ServerURL checks
Date: Thu, 09 Jan 2025 06:12:39 +0000
Message-ID: <358255.rc1908216936@nixpkgs.nixlore.dev>
In-Reply-To: <358255.patch.f1bdc1213bf0@nixpkgs.nixlore.dev>
References: <358255@nixpkgs.nixlore.dev> <358255.patch.f1bdc1213bf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358255#discussion_r1908216936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/headscale/default.nix b/pkgs/servers/headscale/default.nix
> @@ -16,6 +16,9 @@ buildGoModule rec {
>      hash = "sha256-5tlnVNpn+hJayxHjTpbOO3kRInOYOFz0pe9pwjXZlBE=";
>    };
>  
> +  # Merged post-v0.23.0, so should be removed with next release.
> +  patches = [ ./patches/config-loosen-up-BaseDomain-and-ServerURL-checks.patch ];

patches don't need to be in a subdirectory
