From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qsv: enable all features, qsvlite: init
Date: Fri, 23 May 2025 13:20:20 +0000
Message-ID: <407590.c2904404965@nixpkgs.nixlore.dev>
In-Reply-To: <407590@nixpkgs.nixlore.dev>
References: <407590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407590#issuecomment-2904404965
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It might make sense to gate this feature behind an override option / feature gate
> 
> I disagree, this will force everyone who need sqlp (the main feature of qsv IMO) to build qsv from source. Compile times are not an issue for hydra.

I'd appreciate another opinion on this.
