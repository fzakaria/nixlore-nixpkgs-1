From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-httpd: init at 0.11.0
Date: Sat, 22 Jun 2024 05:04:37 +0000
Message-ID: <321580.rc1649562633@nixpkgs.nixlore.dev>
In-Reply-To: <321580.rc1649460139@nixpkgs.nixlore.dev>
References: <321580@nixpkgs.nixlore.dev> <321580.rc1649460139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321580#discussion_r1649562633
X-GitHub-Login: gador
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

Thats the official description as seen here https://app.radicle.xyz/nodes/seed.radicle.garden/rad:z4V1sjrXqjvFdnCUbxPFqd5p4DtH5/tree/radicle-httpd/radicle-httpd.1.adoc

Also it says `JSON HTTP API` ;-)
