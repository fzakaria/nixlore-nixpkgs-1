From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.kdl: init
Date: Tue, 15 Jul 2025 21:36:59 +0000
Message-ID: <412029.c3075790099@nixpkgs.nixlore.dev>
In-Reply-To: <412029@nixpkgs.nixlore.dev>
References: <412029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412029#issuecomment-3075790099
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I would expect the aforementioned nix code to generate this instead:
> 
> > 
> 
> > ```kdl
> 
> > simplified_ui # true;
> 
> > ```
> 
> 
> 
> With a space in between `#` and `true`? That's invalid KDL. Is this a typo, and you only meant to show the difference in explicitly-empty vs elided children (which are identical, as you've noticed)?

That was indeed a typo, and yes that is exactly what I meant. Just realized afterwards that they are identical
