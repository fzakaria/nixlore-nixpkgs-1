From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lubelogger: init at 1.2.1
Date: Sun, 28 Jan 2024 22:36:41 +0000
Message-ID: <283610.rc1468951606@nixpkgs.nixlore.dev>
In-Reply-To: <283610.r1847644628@nixpkgs.nixlore.dev>
References: <283610@nixpkgs.nixlore.dev> <283610.r1847644628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283610#discussion_r1468951606
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lubelog/package.nix b/pkgs/by-name/lu/lubelog/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  executables = [ "CarCareTracker" ]; # This wraps "$out/lib/$pname/foo" to `$out/bin/foo`.
> +
> +  packNupkg = true; # This packs the project as "foo-0.1.nupkg" at `$out/share`.
> +
> +  meta = with lib; {
> +    description = "Vehicle Service Records and Maintainence Tracker";
> +    longDescription = ''

please fill it out or delete it
