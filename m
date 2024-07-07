From: "clerie" <clerie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-firewall-tool: add nftables support
Date: Sun, 07 Jul 2024 17:02:54 +0000
Message-ID: <324615.c2212509975@nixpkgs.nixlore.dev>
In-Reply-To: <324615@nixpkgs.nixlore.dev>
References: <324615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324615#issuecomment-2212509975
X-GitHub-Login: clerie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @nbdd0121, thank you for the effort putting some work into this. Without looking at the details (as in doing a full review), I think that is something we should merge to get some traction into this topic.

Because nobody found a robust solution for deciding between nf- and iptables in the mean time, I think yielding two different packages based on system config is acceptable for now. If someone finds a proper solution we can still change that later.
