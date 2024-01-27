From: "tamara-schmitz" <tamara-schmitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update hardened profile to new recommendations
Date: Sat, 27 Jan 2024 20:37:18 +0000
Message-ID: <275579.c1913329129@nixpkgs.nixlore.dev>
In-Reply-To: <275579@nixpkgs.nixlore.dev>
References: <275579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275579#issuecomment-1913329129
X-GitHub-Login: tamara-schmitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The current `hardened.nix` profile seems to break `nftables` too.
> 
> In addition the kernel logs this nifty warning at startup. I think this one is already mentioned above.
> 
> It gives the impression, that using the current `hardened.nix`-profile makes a system even weaker than more secure?

Yes and this PR fixes the latter issue in particular. I am hoping that someone will merge this soon.

I have not tested this with nftables. Would you be willing to check out my fork?
