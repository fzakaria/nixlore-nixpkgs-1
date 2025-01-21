From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Hetzner Cloud image builder
Date: Tue, 21 Jan 2025 22:43:02 +0000
Message-ID: <375551.rc1924454698@nixpkgs.nixlore.dev>
In-Reply-To: <375551.patch.7e91237dc848@nixpkgs.nixlore.dev>
References: <375551@nixpkgs.nixlore.dev> <375551.patch.7e91237dc848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375551#discussion_r1924454698
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hc/hcloud-upload-image/package.nix b/pkgs/by-name/hc/hcloud-upload-image/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  proxyVendor = true;
> +  vendorHash = "sha256-BDTs1aTU/nxD+zLnGYUYR/Ueo7PmH48zkzmkoZvJXyM=";
> +  subPackages = [ "." ];
> +
> +  meta = {
> +    description = "Quickly upload any raw disk images into your Hetzner Cloud projects!";

```suggestion
    description = "Quickly upload any raw disk images into your Hetzner Cloud projects";
```
