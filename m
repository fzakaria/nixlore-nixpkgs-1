From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.kdl: init
Date: Thu, 17 Jul 2025 17:36:07 +0000
Message-ID: <412029.c3084894107@nixpkgs.nixlore.dev>
In-Reply-To: <412029@nixpkgs.nixlore.dev>
References: <412029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412029#issuecomment-3084894107
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nezia1:
> 
> > I have concerns on how this would be incorporated into modules. I assume that, in order to abide by [RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md), every module would have to implement their own little abstraction over kdl.
> 
> 
> 
> Under RFC42, I wonder if we could add such conversions in a way that would not tie them to applications' settings.

What do you mean by this specifically?

> Given my limited bandwidth tho, I'd rather defer to others on such improvements - I wonder if perhaps this could perhaps be handled in a follow-up PR.

I think this is important, and that this needs to be in this PR, as it will otherwise be an issue if people start writing modules for kdl configured apps and writing their own mapping functions. 

It'd be way better for consistency and I'd be down with helping if that's okay with you :)
