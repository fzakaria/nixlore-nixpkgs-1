From: "jankaifer" <jankaifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package keymapp
Date: Sun, 19 Nov 2023 08:44:07 +0000
Message-ID: <268299.rc1398355366@nixpkgs.nixlore.dev>
In-Reply-To: <268299.rc1398267330@nixpkgs.nixlore.dev>
References: <268299@nixpkgs.nixlore.dev> <268299.rc1398267330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268299#discussion_r1398355366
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

I have not tested this, I just tested it detects keyboard and is able to show layers/layout and keypresses (what I care about).

I flash from chrome, but I will try flashing from keymapp and apply your change if needed.

I'll be able to test it in ~12 hours.
