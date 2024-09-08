From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No DNS inside podman containers of gitea-actions-runner
Date: Sun, 08 Sep 2024 17:44:27 +0000
Message-ID: <340479.c2336767281@nixpkgs.nixlore.dev>
In-Reply-To: <340479@nixpkgs.nixlore.dev>
References: <340479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340479#issuecomment-2336767281
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my experience any DNS server not in the network needs usually some custom config for containers to work. I would suggest to use tcpdump to debug until where the packet is roughly going and then iptables counters to know which rules drops it.
