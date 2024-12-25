From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: init at 4.8.2.3; nixos/programs/amnezia-vpn: init
Date: Wed, 25 Dec 2024 08:03:46 +0000
Message-ID: <367972.c2561699684@nixpkgs.nixlore.dev>
In-Reply-To: <367972@nixpkgs.nixlore.dev>
References: <367972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367972#issuecomment-2561699684
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `openvpn` and `tun2socks` execution path patch. Unfortunately, this does not help.

XRay fails with 602 error, OpenVPN freeze on `Connecting...` state.
