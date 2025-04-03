From: "Sorixelle" <Sorixelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Thu, 03 Apr 2025 01:27:18 +0000
Message-ID: <327982.c2774099668@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2774099668
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't say I've seen any reproducibility issues - the only thing I'm calling out to surfer for in that derivation is to apply the patches and do it's assorted file reshuffling (essentially just prepare a source tree for building). It doesn't make any network requests, and I don't think there's anything in the import job that does anything non-reproducible, so as far as I'm aware it should be fine.
