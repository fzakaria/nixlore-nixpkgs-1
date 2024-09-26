From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] protonvpn-gui: 4.4.4 -> 4.6.0
Date: Thu, 26 Sep 2024 22:14:01 +0000
Message-ID: <343204.c2378028261@nixpkgs.nixlore.dev>
In-Reply-To: <343204@nixpkgs.nixlore.dev>
References: <343204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343204#issuecomment-2378028261
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for taking care of the reverts 👍🏻 I've approved and merged them to keep the time it's broken (even it's unstable) as low as possible and I don't see a big risk in these MRs anyway.
> 
> I'm still trying to figure out the connection timeouts when using wireguard - but besides that how does the issue [here](https://github.com/NixOS/nixpkgs/pull/343204#issuecomment-2377755122) occur/reproduce?

It happens sometimes when you start the application. I haven't found a reproducible method to trigger it, but I've seen it happen more than a few times by now.
