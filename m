From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.netbox-interface-synchronization: 4.1.6 -> 4.1.7
Date: Thu, 05 Jun 2025 06:18:16 +0000
Message-ID: <413560.c2942911757@nixpkgs.nixlore.dev>
In-Reply-To: <413560@nixpkgs.nixlore.dev>
References: <413560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413560#issuecomment-2942911757
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I guess this requires NetBox 4.3.
> > Do not merge without manual testing with the latest NetBox version (currently 4.2.9), please.
> 
> It says `Tested with NetBox versions 4.0.0 - 4.3.1`, so should still be compatible with older versions?

If your confident that it works, you may merge it. I didn't had time to test this yet, but I agree from looking at the changes that this might work, there was also a discussion about this in https://github.com/NetTech2001/netbox-interface-synchronization/pull/23. We had an issues before with plugin comparability, so I'm being extra cautious.
