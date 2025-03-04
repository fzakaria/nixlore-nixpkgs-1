From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnetcdf: init at 1.14.0
Date: Tue, 04 Mar 2025 18:57:12 +0000
Message-ID: <386926.rc1980050377@nixpkgs.nixlore.dev>
In-Reply-To: <386926.patch.6b8dd0cf7bc3@nixpkgs.nixlore.dev>
References: <386926@nixpkgs.nixlore.dev> <386926.patch.6b8dd0cf7bc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386926#discussion_r1980050377
X-GitHub-Login: markuskowa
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

It does not mention BSD, but it sounds like a BSD 3 clause license, which is probably closer than "free" here.
