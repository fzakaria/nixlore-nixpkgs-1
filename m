From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cloudflare-ddns: init at 1.15.1
Date: Thu, 11 Sep 2025 23:19:48 +0000
Message-ID: <394668.rc2342561773@nixpkgs.nixlore.dev>
In-Reply-To: <394668.patch.4b567a39f115@nixpkgs.nixlore.dev>
References: <394668@nixpkgs.nixlore.dev> <394668.patch.4b567a39f115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394668#discussion_r2342561773
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudflare-ddns/package.nix b/pkgs/by-name/cl/cloudflare-ddns/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  vendorHash = "sha256-XIfPL1BNA8mcQH+w4AhThh80gh/1vUjKDtFN97O5zqw=";
> +
> +  subPackages = [
> +    "cmd/ddns"
> +  ];
> +
> +  meta = {
> +    description = "A dynamic DNS (DDNS) client for Cloudflare";

```suggestion
    description = "Dynamic DNS (DDNS) client for Cloudflare";
```
