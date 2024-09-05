From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] protonvpn-gui: 4.3.0 -> 4.4.4
Date: Thu, 05 Sep 2024 17:47:39 +0000
Message-ID: <334674.rc1745942054@nixpkgs.nixlore.dev>
In-Reply-To: <334674.rc1730336501@nixpkgs.nixlore.dev>
References: <334674@nixpkgs.nixlore.dev> <334674.rc1730336501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334674#discussion_r1745942054
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/proton-vpn-killswitch-network-manager-wireguard/default.nix b/pkgs/development/python-modules/proton-vpn-killswitch-network-manager-wireguard/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    # Solves ImportError: cannot import name NM, introspection typelib not found
> +    gobject-introspection
> +    setuptools
> +  ];
> +
> +  propagatedBuildInputs = [

See below - can do it for all of protonvpn-gui's packages in this MR as one additional commit or as follow-up PR
