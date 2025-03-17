From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Mon, 17 Mar 2025 19:35:35 +0000
Message-ID: <367695.c2730624396@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2730624396
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Exo can't do broadcast discovery from containers
> 
> 
> 
> Irrelevant, but shouldn't be a problem if you set your containers up properly, with dedicated IP addresses (macvlan, etc).

Podman being rootless means it needs extra help from root with setting up that type of networking... it gets brittle/unreproducible quickly even if one does succeed in getting it to work (some folks have or are trying in Exo issues); all that effort is also throwaway if ROCm for gfx10 gets fixed here so PyTorch w/ ROCm support and everything else that depends on it can un-break in NixOS.
