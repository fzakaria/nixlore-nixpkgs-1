From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nolibc: init
Date: Sun, 27 Apr 2025 18:30:34 +0000
Message-ID: <402322.rc2062694403@nixpkgs.nixlore.dev>
In-Reply-To: <402322.patch.14e8d8782e84@nixpkgs.nixlore.dev>
References: <402322@nixpkgs.nixlore.dev> <402322.patch.14e8d8782e84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402322#discussion_r2062694403
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nolibc/package.nix b/pkgs/by-name/no/nolibc/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  inherit (linuxHeaders) version src;
> +
> +  # Nolibc depends on these headers
> +  propagatedBuildInputs = [ linuxHeaders ];
> +
> +  makeFlags = [
> +    "-Ctools/include/nolibc"

sourceRoot?
