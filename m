From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_protonvpn-gui_legacy_=E2=86=92_gtk-ver?=
Date: Sun, 12 Nov 2023 23:33:07 +0000
Message-ID: <264004.c1807281137@nixpkgs.nixlore.dev>
In-Reply-To: <264004@nixpkgs.nixlore.dev>
References: <264004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264004#issuecomment-1807281137
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes sense then. V3 has a similar approach, except that we have to package 11 Python modules for this. Gonna list them:
 - [x]  `python-proton-core`
 - [x]  `python-proton-vpn-session`
 - [x]  `python-proton-vpn-network-manager`
 - [x]  `python-proton-vpn-killswitch-network-manager`
 - [x]  `python-proton-vpn-connection`
 - [x]  `python-proton-vpn-killswitch`
 - [x]  `python-proton-vpn-api-core`
 - [x]  `python-proton-vpn-network-manager-openvpn`
 - [x]  `python-proton-keyring-linux`
 - [x]  `python-proton-keyring-linux-secretservice`
 - [x]  `python-proton-vpn-logger`
 - [x]  `protonvpn-gui` (v4)
