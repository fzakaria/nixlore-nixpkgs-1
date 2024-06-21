From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-httpd: init at 0.11.0
Date: Fri, 21 Jun 2024 21:55:55 +0000
Message-ID: <321580.rc1649460139@nixpkgs.nixlore.dev>
In-Reply-To: <321580.patch.ff0671b1c457@nixpkgs.nixlore.dev>
References: <321580@nixpkgs.nixlore.dev> <321580.patch.ff0671b1c457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321580#discussion_r1649460139
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicle-httpd/package.nix b/pkgs/by-name/ra/radicle-httpd/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    done
> +  '';
> +
> +  meta = {
> +    description = "Radicle httpd";
> +    longDescription = ''
> +      A Radicle HTTP daemon exposing a JSON HTTP API that allows someone to browse local
> +      repositories on a Radicle node via their web browser.

For browsing with a web browser you would use Radicle Explorer. `radicle-httpd` itself is just the API that Radicle Explorer uses.
