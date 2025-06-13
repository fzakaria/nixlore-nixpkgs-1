From: "Soveu" <Soveu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpcap: Provide libpcap.so.0.8 symlink for compatibility with debian software
Date: Fri, 13 Jun 2025 20:22:35 +0000
Message-ID: <416540.c2971558105@nixpkgs.nixlore.dev>
In-Reply-To: <416540@nixpkgs.nixlore.dev>
References: <416540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416540#issuecomment-2971558105
X-GitHub-Login: Soveu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/416225#issuecomment-2971009980
> Hmm, so soversions exist for a reason. I wonder if libpcap.so.1 which we are having in nixpkgs is actually ABI-compatible to libpcap.so.0.

To be fair, libpcap 0.8 was released over 20 years ago, so there is very little chance of software relying on it still existing, while it seems to be the norm for Debian and Fedora packages to link to it :thinking:
