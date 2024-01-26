From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Fri, 26 Jan 2024 14:41:51 +0000
Message-ID: <283768.c1912175838@nixpkgs.nixlore.dev>
In-Reply-To: <283768@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#issuecomment-1912175838
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: I successfully wired up CoreDNS to the public DNS network resolving Netmaker's private instances without any clients-side configuration:
```
kdn@krul ~/d/g/n/nix-configs (main)> dig +short wg-0.temporary-network.net.subsidize-stroller.kdn.im.
10.177.68.1
```
seems to fully address https://github.com/NixOS/nixpkgs/issues/260817
