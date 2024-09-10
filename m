From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] protonvpn-gui: 4.3.0 -> 4.4.4
Date: Tue, 10 Sep 2024 23:12:21 +0000
Message-ID: <334674.rc1752921335@nixpkgs.nixlore.dev>
In-Reply-To: <334674.patch.301d342dca3d@nixpkgs.nixlore.dev>
References: <334674@nixpkgs.nixlore.dev> <334674.patch.301d342dca3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334674#discussion_r1752921335
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/proton-vpn-network-manager-wireguard/default.nix b/pkgs/development/python-modules/proton-vpn-network-manager-wireguard/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-DZXixcm2VwXhbN4buABlkybDgXIg/mbeUVHOpdoj0Kw=";
> +  };
> +
> +  nativeBuildInputs = [
> +    # Solves Namespace NM not available
> +    gobject-introspection
> +    setuptools

same here
