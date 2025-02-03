From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aichat: 0.26.0 -> 0.27.0
Date: Mon, 03 Feb 2025 07:39:36 +0000
Message-ID: <377502.rc1938913313@nixpkgs.nixlore.dev>
In-Reply-To: <377502.patch.76cded50a1ad@nixpkgs.nixlore.dev>
References: <377502@nixpkgs.nixlore.dev> <377502.patch.76cded50a1ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377502#discussion_r1938913313
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aichat/package.nix b/pkgs/by-name/ai/aichat/package.nix
> @@ -1,24 +1,26 @@
> [...]
>      repo = "aichat";
>      rev = "v${version}";
> -    hash = "sha256-Hqrwko/HZTHlKzXuqm835fpygOO9wsQx1XkJddH/EUc=";
> +    hash = "sha256-rKvnbauJpyZnJuLtGSjJKwe9wy/y/KLPyorH5u9t0H8=";
>    };
>  
> -  cargoHash = "sha256-4CcwzaPIO+upISizpXHGYfKh9YD4foJAqx7TGgLCHZI=";
> +  cargoHash = "sha256-++UXa5moUc7fhK2GJHm8bvvpBeL2MfRav7OnPldpsZ4=";

```suggestion
  useFetchCargoVendor = true;
  cargoHash = "sha256-++UXa5moUc7fhK2GJHm8bvvpBeL2MfRav7OnPldpsZ4=";
```
This will soon be the new default.
And update `cargoHash`.
