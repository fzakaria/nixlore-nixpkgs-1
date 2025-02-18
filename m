From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-your-shell: Add generate-config script
Date: Tue, 18 Feb 2025 20:11:42 +0000
Message-ID: <383164.rc1960526983@nixpkgs.nixlore.dev>
In-Reply-To: <383164.patch.7f2af7e2a61f@nixpkgs.nixlore.dev>
References: <383164@nixpkgs.nixlore.dev> <383164.patch.7f2af7e2a61f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383164#discussion_r1960526983
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-your-shell/package.nix b/pkgs/by-name/ni/nix-your-shell/package.nix
> @@ -2,30 +2,45 @@
> [...]
> +    version = "1.4.6";
>  
> -  useFetchCargoVendor = true;
> -  cargoHash = "sha256-zQpK13iudyWDZbpAN8zm9kKmz8qy3yt8JxT4lwq4YF0=";
> +    src = fetchFromGitHub {
> +      owner = "MercuryTechnologies";
> +      repo = "nix-your-shell";
> +      rev = "v${version}";

```suggestion
      tag = "v${version}";
```
