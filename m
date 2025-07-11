From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cup-docker{,-noserver}: init at 3.4.0
Date: Fri, 11 Jul 2025 04:11:26 +0000
Message-ID: <412710.rc2199511304@nixpkgs.nixlore.dev>
In-Reply-To: <412710.rc2196302440@nixpkgs.nixlore.dev>
References: <412710@nixpkgs.nixlore.dev> <412710.rc2196302440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412710#discussion_r2199511304
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cup-docker/package.nix b/pkgs/by-name/cu/cup-docker/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +  passthru = {
> +    inherit web;
> +    updateScript = nix-update-script {
> +      extraArgs = [
> +        "--subpackage"
> +        "web"
> +      ];

This might be regression on my side. I had that working at some point.
