From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages_latest.prl-tools: 20.1.1-55740 -> 20.1.2-55742
Date: Mon, 02 Dec 2024 14:08:37 +0000
Message-ID: <360709.c2511643874@nixpkgs.nixlore.dev>
In-Reply-To: <360709@nixpkgs.nixlore.dev>
References: <360709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360709#issuecomment-2511643874
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's a known issue. On my machine, I've made and applied [a quick patch](https://github.com/wegank/nixos-config/blob/main/hardware/parallels/linux-6.12.patch) for that, but I'd still wait for an official (and more correct) fix.
