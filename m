From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xrootd: 5.6.6 -> 5.7.1
Date: Sat, 05 Oct 2024 13:22:29 +0000
Message-ID: <345954.c2395056612@nixpkgs.nixlore.dev>
In-Reply-To: <345954@nixpkgs.nixlore.dev>
References: <345954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345954#issuecomment-2395056612
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The `doCheck = false` setting reflects the status quo. Enabling it would be good, but the work might not be trivial.
> 
> Do you think we can merge without them?

I think so. At least we have `xrootd.tests.test-xrdcp` to ensure basic functionality.
