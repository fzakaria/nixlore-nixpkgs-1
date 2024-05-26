From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] proxmox-auto-install-assistant: init at 8.2.6
Date: Sun, 26 May 2024 10:10:09 +0000
Message-ID: <314740.rc1615149192@nixpkgs.nixlore.dev>
In-Reply-To: <314740.patch.bd7f07de25db@nixpkgs.nixlore.dev>
References: <314740@nixpkgs.nixlore.dev> <314740.patch.bd7f07de25db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314740#discussion_r1615149192
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxmox-auto-install-assistant/package.nix b/pkgs/by-name/pr/proxmox-auto-install-assistant/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "proxmox-auto-install-assistant";
> +  version = "8.2.6";
> +
> +  src = fetchurl {
> +    url = "http://download.proxmox.com/debian/pve/dists/bookworm/pve-no-subscription/binary-amd64/proxmox-auto-install-assistant_${version}_amd64.deb";

They surely have a https download link
