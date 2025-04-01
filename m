From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] protonvpn-gui: 4.8.2 -> 4.9.5
Date: Tue, 01 Apr 2025 07:45:21 +0000
Message-ID: <384058.c2768479219@nixpkgs.nixlore.dev>
In-Reply-To: <384058@nixpkgs.nixlore.dev>
References: <384058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384058#issuecomment-2768479219
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it should, but I haven't looked deeper into this. Probably a ticket should be created for this, or someone should try this behavior on a non-NixOS distro to see if it's an upstream issue. If it is, a bug should be raised for this.
Same would be ideal to test the ipv6 connectivity using Wireguard. If everything works on those distros we should have at least a bug tracking this issue in nixpkgs.
