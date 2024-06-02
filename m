From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Playwright: browser improvements, update
Date: Sun, 02 Jun 2024 17:46:23 +0000
Message-ID: <298944.rc1623617103@nixpkgs.nixlore.dev>
In-Reply-To: <298944.rc1538042329@nixpkgs.nixlore.dev>
References: <298944@nixpkgs.nixlore.dev> <298944.rc1538042329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298944#discussion_r1623617103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/firefox.nix b/pkgs/development/web/playwright/firefox.nix
> @@ -0,0 +1,51 @@
> [...]
> +}:
> +let
> +  suffix' = if suffix == "linux"
> +            then "ubuntu-22.04"
> +            else suffix;
> +in
> +stdenv.mkDerivation {
> +  name = "firefox";

Please squash the review commits into the initial ones. That makes reviewing a lot easier
