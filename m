From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnetcdf: init at 1.14.0
Date: Tue, 04 Mar 2025 19:33:19 +0000
Message-ID: <386926.rc1980113537@nixpkgs.nixlore.dev>
In-Reply-To: <386926.rc1980050377@nixpkgs.nixlore.dev>
References: <386926@nixpkgs.nixlore.dev> <386926.rc1980050377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386926#discussion_r1980113537
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pn/pnetcdf/package.nix b/pkgs/by-name/pn/pnetcdf/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    homepage = "https://parallel-netcdf.github.io/";
> +    license = with lib.licenses; [
> +      # Files: *
> +      # Copyright: (c) 2003 Northwestern University and Argonne National Laboratory
> +      free

It looks like ~~very different~~ close to what i have seem in https://spdx.org/licenses/BSD-3-Clause.html.
