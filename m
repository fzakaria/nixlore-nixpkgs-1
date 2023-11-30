From: "jankaifer" <jankaifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package keymapp
Date: Thu, 30 Nov 2023 18:03:55 +0000
Message-ID: <268299.rc1411081651@nixpkgs.nixlore.dev>
In-Reply-To: <268299.rc1398267330@nixpkgs.nixlore.dev>
References: <268299@nixpkgs.nixlore.dev> <268299.rc1398267330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268299#discussion_r1411081651
X-GitHub-Login: jankaifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keymapp/default.nix b/pkgs/applications/misc/keymapp/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://oryx.nyc3.cdn.digitaloceanspaces.com/keymapp/keymapp-${version}.tar.gz";
> +    hash = "sha256-e9Ty3gMb+nkXGK8sND4ljyrIxP+1fLasiV6DoTiWmsU=";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook

Ah sorry, It't late here. I completely missed your other suggestion https://github.com/NixOS/nixpkgs/pull/268299#discussion_r1409768020

I'll do it like that I didn't realize I can tweak GAppsWrapper so easily.
