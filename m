From: "raj-magesh" <raj-magesh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mullvad{,-vpn}: 2025.{6,3} -> 2025.7, openvpn-mullvad: 2.6.0 -> 2.6.8
Date: Tue, 08 Jul 2025 22:04:24 +0000
Message-ID: <422561.c3050416907@nixpkgs.nixlore.dev>
In-Reply-To: <422561@nixpkgs.nixlore.dev>
References: <422561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422561#issuecomment-3050416907
X-GitHub-Login: raj-magesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this update, my networking broke completely and even rollbacks somehow didn't work, as described here: https://github.com/NixOS/nixpkgs/issues/314694

I removed mullvad-vpn from my NixOS configuration and things returned to normal. Restarting the mullvad-daemon didn't suffice. Not sure what the root cause is.
