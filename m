From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hddfancontrol: use attrset for config
Date: Mon, 31 Mar 2025 11:56:29 +0000
Message-ID: <394826.c2766002786@nixpkgs.nixlore.dev>
In-Reply-To: <394826@nixpkgs.nixlore.dev>
References: <394826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394826#issuecomment-2766002786
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently testing on my homelab with my LFF and SFF drive bays, which have separate fans and drives for monitoring, and it seems to be working great. 

I have an unrelated issue where hddtemp segfaults sometimes when probing my SSDs but that's not nix's fault.
