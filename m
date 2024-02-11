From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lubelogger: init at 1.2.1
Date: Sun, 11 Feb 2024 14:59:54 +0000
Message-ID: <283610.rc1485610656@nixpkgs.nixlore.dev>
In-Reply-To: <283610.r1874384365@nixpkgs.nixlore.dev>
References: <283610@nixpkgs.nixlore.dev> <283610.r1874384365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283610#discussion_r1485610656
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lubelog/package.nix b/pkgs/by-name/lu/lubelog/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  executables = [ "CarCareTracker" ]; # This wraps "$out/lib/$pname/foo" to `$out/bin/foo`.
> +
> +  packNupkg = true; # This packs the project as "foo-0.1.nupkg" at `$out/share`.
> +
> +  meta = with lib; {
> +    description = "Vehicle Service Records and Maintainence Tracker";
> +    longDescription = ''
> +      Self-Hosted, Open-Source, Unconventionally-Named Vehicle Maintenance Records and Fuel Mileage Tracker

```suggestion
    description = "Vehicle service records and maintainence tracker";
    longDescription = ''
      Self-hosted, open-source, unconventionally-named vehicle maintenance records and fuel mileage tracker
```

It's not a cryptonym or a codename, it's just description and should be written as description - first letter uppercase, without trailing dot. https://nixos.org/manual/nixpkgs/stable/#var-meta-description
