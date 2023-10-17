From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vpn-slice: add iproute2,iptables to propagatedBuildInputs
Date: Tue, 17 Oct 2023 17:58:56 +0000
Message-ID: <261216.c1766902136@nixpkgs.nixlore.dev>
In-Reply-To: <261216@nixpkgs.nixlore.dev>
References: <261216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261216#issuecomment-1766902136
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Originally not, now I just realized that `/sbin/iptables` matches `/sbin/ip`, thus making the replace not work :/ This should be fixed now, sorry for the noise...
