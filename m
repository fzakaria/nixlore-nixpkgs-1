From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torcheval: init at 0.0.7
Date: Mon, 03 Feb 2025 08:46:51 +0000
Message-ID: <376129.c2630308647@nixpkgs.nixlore.dev>
In-Reply-To: <376129@nixpkgs.nixlore.dev>
References: <376129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376129#issuecomment-2630308647
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > @mweinelt are you fine with this vendoring approach of `torchtnt-nightly` ?
> > 
> > 
> > torchtnt is a leaf package, so feel free to bump it to an unstable version instead of taking this approach.
> > cc @nim65s
> 
> This is fine for me, thanks for the cc

I opened https://github.com/NixOS/nixpkgs/pull/378943 as they publish a dedicated `-nightly` variant on Pypi.
