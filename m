From: "AveryanAlex" <AveryanAlex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/{wg-quick,wireguard}: add AmneziaWG support
Date: Sat, 08 Feb 2025 11:34:48 +0000
Message-ID: <341663.c2645108806@nixpkgs.nixlore.dev>
In-Reply-To: <341663@nixpkgs.nixlore.dev>
References: <341663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341663#issuecomment-2645108806
X-GitHub-Login: AveryanAlex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for my delay, I added assertion for networkd. If everyone is OK with the current "type" implementation, it can be merged.

Also I can work on these changes if someone will find them useful:
Add an exception for amneziawg interfaces on networkd hosts and use "legacy" systemd service with scripts for them.
Rework this implementation to use "package" instead of "type".
