From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ejson2env: 2.0.7 -> 2.0.8
Date: Fri, 13 Jun 2025 16:21:17 +0000
Message-ID: <410217.rc2145467462@nixpkgs.nixlore.dev>
In-Reply-To: <410217.patch.2678016dd07f@nixpkgs.nixlore.dev>
References: <410217@nixpkgs.nixlore.dev> <410217.patch.2678016dd07f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410217#discussion_r2145467462
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ej/ejson2env/package.nix b/pkgs/by-name/ej/ejson2env/package.nix
> @@ -10,16 +10,16 @@
> [...]
>    pname = "ejson2env";
> -  version = "2.0.7";
> +  version = "2.0.8";
>  
>    src = fetchFromGitHub {
>      owner = "Shopify";
>      repo = pname;
>      rev = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
