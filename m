From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Thu, 27 Jun 2024 20:35:03 +0000
Message-ID: <314440.rc1657787712@nixpkgs.nixlore.dev>
In-Reply-To: <314440.rc1656956803@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev> <314440.rc1656956803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#discussion_r1657787712
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicle-httpd/package.nix b/pkgs/by-name/ra/radicle-httpd/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Radicle httpd";
> +    longDescription = ''
> +      A Radicle HTTP daemon exposing a JSON HTTP API that allows someone to browse local
> +      repositories on a Radicle node via their web browser.
> +    '';

- [X] Drop this file, merged in the PR it was copied from.
