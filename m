From: "satoqz" <satoqz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jfrog-cli: 2.56.1 -> 2.70.0, update go version
Date: Thu, 10 Oct 2024 17:51:28 +0000
Message-ID: <347746.rc1795869540@nixpkgs.nixlore.dev>
In-Reply-To: <347746.patch.25bea19c7130@nixpkgs.nixlore.dev>
References: <347746@nixpkgs.nixlore.dev> <347746.patch.25bea19c7130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347746#discussion_r1795869540
X-GitHub-Login: satoqz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/jfrog-cli/default.nix b/pkgs/tools/misc/jfrog-cli/default.nix
> @@ -1,37 +1,22 @@
> [...]
> -    '';
> -  };
> -
> -  # Copy the modified go.mod we got from the vendoring process.
> -  preBuild = ''
> -    cp vendor/go.mod go.mod
> -  '';
> +  vendorHash = "sha256-CT+flwvPC9IRWBMyCHtj25F/szeeno9OHMs3+D0J58g=";

```suggestion
  proxyVendor = true;
  vendorHash = "sha256-1xUCQF2UDHAmzibixv9pR6G2gvXxIStCyBuz608UpIQ=";
```
