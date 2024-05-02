From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] varnish75: init at 7.5.0, varnish: varnish74 -> varnish75, varnish74: drop
Date: Thu, 02 May 2024 20:21:24 +0000
Message-ID: <305789.c2091489561@nixpkgs.nixlore.dev>
In-Reply-To: <305789@nixpkgs.nixlore.dev>
References: <305789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305789#issuecomment-2091489561
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a warning is not really a possibility we have and it will contribute to a general "warning fatigue". Anyway OfBorg would not be happy about it :) 

In any cases breaking changes are now restricted so we will have to live with it for 24.05. I'm closing this PR, I have opened #308604 to add Varnish 7.5. I will move `varnish` to use it after the branch-off.
