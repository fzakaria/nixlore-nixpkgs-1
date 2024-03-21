From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vidmerger: init at 0.3.2
Date: Thu, 21 Mar 2024 00:58:56 +0000
Message-ID: <297266.c2010994213@nixpkgs.nixlore.dev>
In-Reply-To: <297266@nixpkgs.nixlore.dev>
References: <297266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297266#issuecomment-2010994213
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ByteSudoer Thanks for the work so far.

Just to reiterate my previous review, which remains to be addressed: this is an unfree package and the license should reflect this.

I'd recommend adding the "commons clause" (which is what makes it unfree) to the main licenses list (`lib/licenses.nix`) in a separate initial commit, as it is used by other projects. It can then be used in this package (`meta.license` can be a list).
