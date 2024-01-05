From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package s3scanner
Date: Fri, 05 Jan 2024 09:01:38 +0000
Message-ID: <278867.rc1442637854@nixpkgs.nixlore.dev>
In-Reply-To: <278867.r1805574619@nixpkgs.nixlore.dev>
References: <278867@nixpkgs.nixlore.dev> <278867.r1805574619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278867#discussion_r1442637854
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12964,6 +12964,10 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
>  
> +  s3scanner = callPackage ../by-name/s3/s3scanner/package.nix {
> +    buildGoModule = buildGo119Module;
> +  };
> +

You do not need to do this when adding packages under the `by-name` convention
```suggestion
```
