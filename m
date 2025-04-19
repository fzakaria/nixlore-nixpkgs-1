From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] just-formatter: init at 1.1.0
Date: Sat, 19 Apr 2025 12:19:08 +0000
Message-ID: <400011.rc2051465007@nixpkgs.nixlore.dev>
In-Reply-To: <400011.patch.d5edf193f545@nixpkgs.nixlore.dev>
References: <400011@nixpkgs.nixlore.dev> <400011.patch.d5edf193f545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400011#discussion_r2051465007
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/just-formatter/package.nix b/pkgs/by-name/ju/just-formatter/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "1.1.0";
> +
> +  src = fetchCrate {
> +    inherit pname version;
> +    hash = "sha256-HTv55WquFieWmkEKX5sbBOVyYxzjcB/NrMkxbQsff90=";
> +  };
> +
> +  useFetchCargoVendor = true;

```suggestion
```

update your local nixpkgs checkout
