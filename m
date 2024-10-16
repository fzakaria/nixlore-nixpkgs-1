From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] protonvpn-gui: 4.4.4 -> 4.6.0
Date: Wed, 16 Oct 2024 14:08:45 +0000
Message-ID: <343204.rc1803186853@nixpkgs.nixlore.dev>
In-Reply-To: <343204.rc1802958033@nixpkgs.nixlore.dev>
References: <343204@nixpkgs.nixlore.dev> <343204.rc1802958033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343204#discussion_r1803186853
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonvpn-gui/default.nix b/pkgs/applications/networking/protonvpn-gui/default.nix
> @@ -14,6 +14,7 @@
>    proton-vpn-connection,
>    proton-vpn-killswitch,
>    proton-vpn-killswitch-network-manager,
> +  proton-vpn-local-agent,

Makes sense. So, just to confirm, should I create a create a clean PR for the local agent in here just to add it here for the update?

Edit:
PR for the init: https://github.com/NixOS/nixpkgs/pull/349048
