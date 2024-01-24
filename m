From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: split pgo profile generation into separate drv
Date: Wed, 24 Jan 2024 23:56:38 +0000
Message-ID: <283585.c1909118794@nixpkgs.nixlore.dev>
In-Reply-To: <283585@nixpkgs.nixlore.dev>
References: <283585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283585#issuecomment-1909118794
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is there a way to instruct cache.nixos.org to not keep a derivation?
> 
> `meta.hydraPlatforms = [ ]` but that only works if the final derivation has no references to the intermediate IIRC.

I checked locally, if I run gc the intermediate does get deleted.
