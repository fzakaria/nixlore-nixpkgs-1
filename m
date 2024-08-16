From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: init at 3.7.0
Date: Fri, 16 Aug 2024 00:11:29 +0000
Message-ID: <334274.rc1719139982@nixpkgs.nixlore.dev>
In-Reply-To: <334274.patch.4a8caa04a807@nixpkgs.nixlore.dev>
References: <334274@nixpkgs.nixlore.dev> <334274.patch.4a8caa04a807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334274#discussion_r1719139982
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  # https://github.com/NixOS/nixpkgs/issues/25959
> +  hardeningDisable = [ "fortify" ];
> +
> +  src = fetchFromGitHub {
> +    owner = "kata-containers";
> +    repo = "kata-containers";
> +    rev = version;
> +    sha256 = "sha256-Ir+/ZZJHm6E+044wczU3UvL+Py9Wprgw2QKJaYyDrKU=";

```suggestion
    hash = "sha256-Ir+/ZZJHm6E+044wczU3UvL+Py9Wprgw2QKJaYyDrKU=";
```
`sha256` is being phased out.
