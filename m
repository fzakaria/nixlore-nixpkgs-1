From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hired: init at 0.14.3
Date: Sat, 09 Aug 2025 21:33:11 +0000
Message-ID: <383410.rc2264985231@nixpkgs.nixlore.dev>
In-Reply-To: <383410.patch.1e0fbbfb86d6@nixpkgs.nixlore.dev>
References: <383410@nixpkgs.nixlore.dev> <383410.patch.1e0fbbfb86d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383410#discussion_r2264985231
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hired/package.nix b/pkgs/by-name/hi/hired/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    repo = "hired";
> +    tag = version;
> +    hash = "sha256-A1iz34CSc6GWo6FvkGwIgUwMmYaIzwdCzZFACFSZ9qI=";
> +    fetchSubmodules = true;
> +  };
> +
> +  cargoHash = "sha256-nWc3vcqYbJnjYLjKyZQBFR7tSaPaSu0+TvOIBAKKtnQ=";
> +  useFetchCargoVendor = true;

```suggestion
```
no need
