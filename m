From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iwe: init at 0.0.17
Date: Wed, 05 Feb 2025 16:04:40 +0000
Message-ID: <379477.rc1943243539@nixpkgs.nixlore.dev>
In-Reply-To: <379477.patch.dde19949debe@nixpkgs.nixlore.dev>
References: <379477@nixpkgs.nixlore.dev> <379477.patch.dde19949debe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379477#discussion_r1943243539
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/iw/iwe/package.nix b/pkgs/by-name/iw/iwe/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  version = "0.0.15";
> +
> +  src = fetchCrate {
> +    inherit version pname;
> +    hash = "sha256-BHpDWN75DcFnke749aGmcCYrGrInif1kNkirR5pbAUs=";
> +  };
> +
> +  cuseFetchCargoVendor = true;

```suggestion
  useFetchCargoVendor = true;
```
