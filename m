From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Playwright: browser improvements, update
Date: Tue, 02 Apr 2024 11:41:53 +0000
Message-ID: <298944.rc1547703284@nixpkgs.nixlore.dev>
In-Reply-To: <298944.rc1538042329@nixpkgs.nixlore.dev>
References: <298944@nixpkgs.nixlore.dev> <298944.rc1538042329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298944#discussion_r1547703284
X-GitHub-Login: phaer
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

Inheriting most of the attributes now.
