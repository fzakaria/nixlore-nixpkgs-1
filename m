From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mullvad{,-vpn}: 2025.{6,3} -> 2025.7, openvpn-mullvad: 2.6.0 -> 2.6.8
Date: Wed, 09 Jul 2025 00:25:54 +0000
Message-ID: <422561.c3050658102@nixpkgs.nixlore.dev>
In-Reply-To: <422561@nixpkgs.nixlore.dev>
References: <422561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422561#issuecomment-3050658102
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After this update, my networking broke completely and even rollbacks somehow didn't work, as described here: #314694
> 
> I removed mullvad-vpn from my NixOS configuration and things returned to normal. Restarting the mullvad-daemon didn't suffice. Not sure what the root cause is.

Hey @raj-magesh, I saw something similar. Thanks for mentioning #314694 . I'll try re-setting `services.mullvad-vpn.enable = true;` again and see if I can get more info
