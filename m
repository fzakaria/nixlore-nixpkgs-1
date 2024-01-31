From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Wed, 31 Jan 2024 10:19:06 +0000
Message-ID: <283768.c1918805435@nixpkgs.nixlore.dev>
In-Reply-To: <283768@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#issuecomment-1918805435
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a few rounds of testing all the functionality I learned that free self-hosted Netmaker version dropped support for peers to talk to each other from behind NAT in favor of a paid feature (failovers) in https://github.com/gravitl/netmaker/releases/tag/v0.22.0 , making it effectively useless for free/personal use.

I don't think I have much interest in continuing this PR apart from getting experience on merging stuff into `nixpkgs`
