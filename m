From: "Andreas02-dev" <Andreas02-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] protonvpn-gui: 4.1.10 -> 4.3.0
Date: Fri, 19 Apr 2024 15:47:19 +0000
Message-ID: <302011.c2066843048@nixpkgs.nixlore.dev>
In-Reply-To: <302011@nixpkgs.nixlore.dev>
References: <302011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302011#issuecomment-2066843048
X-GitHub-Login: Andreas02-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note: there is already a [4.3 release](https://github.com/ProtonVPN/proton-vpn-gtk-app/releases/tag/v4.3.0), you might want to update this PR. Relevant issue: #304819

@WolfangAukang I'm sorry for the quick second ping, however I've had the opportunity to test both this PR and my 4.3.0 branch with NetworkManager 1.46.0 from NixOS Unstable. This PR errors with `AttributeError: 'ProtonVPNAPI' object has no attribute 'settings'`, however my 4.3.0 branch works correctly and allows me to connect to a VPN server.

Could you incorporate my changes to update the version to 4.3.0 so users with NetworkManager 1.46.0 from Unstable can use their VPN again, or is it better for me to open a PR from my [branch](https://github.com/Andreas02-dev/nixpkgs/tree/upgrade/protonvpn-gui_to_4-3-0)?

Looking forward to hearing from you and with kind regards,
Andreas
