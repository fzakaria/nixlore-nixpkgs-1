From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netns-proxy: init at 0.2.1
Date: Sat, 21 Jun 2025 08:58:20 +0000
Message-ID: <418402.rc2159982889@nixpkgs.nixlore.dev>
In-Reply-To: <418402.patch.a1bf410187c6@nixpkgs.nixlore.dev>
References: <418402@nixpkgs.nixlore.dev> <418402.patch.a1bf410187c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418402#discussion_r2159982889
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netns-proxy/package.nix b/pkgs/by-name/ne/netns-proxy/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-rf4cazRrHxHdT4U58sJtAHU2pfZ5+oAerSVdEt9/bGA=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A simple and slim proxy to forward ports from and into linux network namespaces";

```suggestion
    description = "Simple and slim proxy to forward ports from and into linux network namespaces";
```
