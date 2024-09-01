From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spoofdpi: init at 0.10.12
Date: Sun, 01 Sep 2024 16:18:10 +0000
Message-ID: <337795.rc1740156449@nixpkgs.nixlore.dev>
In-Reply-To: <337795.patch.39190e44d41b@nixpkgs.nixlore.dev>
References: <337795@nixpkgs.nixlore.dev> <337795.patch.39190e44d41b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337795#discussion_r1740156449
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spoofdpi/package.nix b/pkgs/by-name/sp/spoofdpi/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    hash = "sha256-GdGOnaIDy7XWWo0MOu+HfQcLrW/PDlRxf0y1jjJrZNQ=";
> +  };
> +
> +  vendorHash = "sha256-47Gt5SI6VXq4+1T0LxFvQoYNk+JqTt3DonDXLfmFBzw=";
> +
> +  meta = {
> +    homepage = "https://github.com/xvzc/SpoofDPI";
> +    description = "A simple and fast anti-censorship tool written in Go";

descriptions should not start with an article
