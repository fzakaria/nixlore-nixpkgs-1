From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package keymapp
Date: Wed, 29 Nov 2023 23:08:50 +0000
Message-ID: <268299.rc1409974699@nixpkgs.nixlore.dev>
In-Reply-To: <268299.rc1398267330@nixpkgs.nixlore.dev>
References: <268299@nixpkgs.nixlore.dev> <268299.rc1398267330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268299#discussion_r1409974699
X-GitHub-Login: Shawn8901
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

Double wrapping may result in errors with em classes an icons (second you don't add, so we likely don't have an icon anyways), so I am not to deep into the topic to know if it's causing trouble.
