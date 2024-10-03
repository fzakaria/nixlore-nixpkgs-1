From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/authentik: init module, authentik: 2024.6.4 -> 2024.8.3
Date: Thu, 03 Oct 2024 15:56:33 +0000
Message-ID: <345940.rc1786477106@nixpkgs.nixlore.dev>
In-Reply-To: <345940.patch.697e7c67db6a@nixpkgs.nixlore.dev>
References: <345940@nixpkgs.nixlore.dev> <345940.patch.697e7c67db6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345940#discussion_r1786477106
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/proxy.nix b/pkgs/by-name/au/authentik/proxy.nix
> @@ -0,0 +1,22 @@
> [...]
> +  vendorHash = "sha256-xaVEyG5fNGh/zmXkewve5V2q2W7u+hqo27GqabAV9H0=";
> +
> +  CGO_ENABLED = 0;
> +
> +  subPackages = [ "cmd/proxy" ];
> +
> +  meta = authentik.meta // {
> +    description = "Authentik proxy outpost which is used for HTTP reverse proxy authentication.";

```suggestion
    description = "Authentik proxy outpost which is used for HTTP reverse proxy authentication";
```
