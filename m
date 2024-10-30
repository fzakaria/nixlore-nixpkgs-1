From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bug: `xdg.portal.config.sway.default` should be list
Date: Wed, 30 Oct 2024 00:17:37 +0000
Message-ID: <352188.c2445553823@nixpkgs.nixlore.dev>
In-Reply-To: <352188@nixpkgs.nixlore.dev>
References: <352188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352188#issuecomment-2445553823
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using mkDefault in a list is often wrong, as specifying the value will overwrite everything.
 
What would you consider as the more idiomatic way to set defaults then? Still, it should be overridable without having to `mkForce` some how.
