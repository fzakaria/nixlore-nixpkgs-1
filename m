From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] protonvpn-gui: 4.9.5 -> 4.9.6
Date: Wed, 23 Apr 2025 20:13:11 +0000
Message-ID: <400949.rc2056809942@nixpkgs.nixlore.dev>
In-Reply-To: <400949.patch.df30da3e5b68@nixpkgs.nixlore.dev>
References: <400949@nixpkgs.nixlore.dev> <400949.patch.df30da3e5b68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400949#discussion_r2056809942
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1493,6 +1493,9 @@ mapAliases {
>    protoc-gen-connect-es = throw "'protoc-gen-connect-es' has been removed because it is deprecated upstream. Functionality has been integrated into 'protoc-gen-es' v2."; # Added 2025-02-18
>    protonup = protonup-ng; # Added 2022-11-06
>    protonvpn-gui_legacy = throw "protonvpn-gui_legacy source code was removed from upstream. Use protonvpn-gui instead."; # Added 2024-10-12
> +  proton-vpn-local-agent = lib.warnOnInstantiate "'proton-vpn-local-agent' has been renamed to 'python3Packages.proton-vpn-local-agent'" (

If there is an executable I think this shouldn't be an alias only.
