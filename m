From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package keymapp
Date: Sun, 17 Dec 2023 14:20:49 +0000
Message-ID: <268299.rc1429174030@nixpkgs.nixlore.dev>
In-Reply-To: <268299.rc1429172407@nixpkgs.nixlore.dev>
References: <268299@nixpkgs.nixlore.dev> <268299.rc1429172407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268299#discussion_r1429174030
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keymapp/default.nix b/pkgs/applications/misc/keymapp/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  src = fetchurl {
> +    url = "https://oryx.nyc3.cdn.digitaloceanspaces.com/keymapp/keymapp-${version}.tar.gz";
> +    hash = "sha256-e9Ty3gMb+nkXGK8sND4ljyrIxP+1fLasiV6DoTiWmsU=";
> +  };
> +
> +  nativeBuildInputs = [
> +    copyDesktopItems
> +    autoPatchelfHook

There is no source available for keymapp and according to email conversation i had with  ZSA they are currently not planning on open source it.

In addition its also mentioned on their website, that they dont have plans on it.

> Like Oryx itself, we will not be open-sourcing Keymapp — but our [fork of QMK](https://github.com/zsa/qmk_firmware/) remains open source, as is our previous flashing utility, Wally ([GitHub link](https://github.com/zsa/wally)). We must balance our love of open-source with pragmatic commercial considerations: We’re a small company and it’s things like this that keep us competitive and enable us to develop new products)
https://blog.zsa.io/keymapp/

Not sure if they added that after my conversation or if it was already there and i oversaw that back the days in the said email conversation.
