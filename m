From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] protonvpn-gui: 4.4.4 -> 4.6.0
Date: Wed, 16 Oct 2024 12:51:23 +0000
Message-ID: <343204.rc1803046454@nixpkgs.nixlore.dev>
In-Reply-To: <343204.rc1802958033@nixpkgs.nixlore.dev>
References: <343204@nixpkgs.nixlore.dev> <343204.rc1802958033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343204#discussion_r1803046454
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

Moved this commit before the protonvpn-gui package.
