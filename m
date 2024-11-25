From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] floorp: 11.20.0 -> 11.21.0
Date: Mon, 25 Nov 2024 10:14:07 +0000
Message-ID: <358775.c2497526831@nixpkgs.nixlore.dev>
In-Reply-To: <358775@nixpkgs.nixlore.dev>
References: <358775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358775#issuecomment-2497526831
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Backport will be done (manually) as always required for Floorp, after this is merged
> 
> I think we should be able to do an automatic backport for 24.11

Right, with 24.11 being stable _now_ it should work. 

Previously automatic backporting was broken, as the `default.nix` in master was formatted (using `nixfmt`), but not in release-24.05.
