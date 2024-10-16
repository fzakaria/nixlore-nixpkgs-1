From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] protonvpn-gui: 4.4.4 -> 4.6.0
Date: Wed, 16 Oct 2024 11:58:02 +0000
Message-ID: <343204.rc1802964451@nixpkgs.nixlore.dev>
In-Reply-To: <343204.patch.74cdad8aa811@nixpkgs.nixlore.dev>
References: <343204@nixpkgs.nixlore.dev> <343204.patch.74cdad8aa811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343204#discussion_r1802964451
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonvpn-gui/default.nix b/pkgs/applications/networking/protonvpn-gui/default.nix
> @@ -17,8 +17,6 @@
>    proton-vpn-local-agent,
>    proton-vpn-logger,
>    proton-vpn-network-manager,
> -  proton-vpn-network-manager-openvpn,

Same thing here, please remove the deps that are no longer required in the pvpn-gui update commit.
