From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.avante-nvim: 0.0.25-unstable-2025-06-21 -> 0.0.25-unstable-2025-06-26
Date: Fri, 27 Jun 2025 14:03:36 +0000
Message-ID: <420358.c3013196210@nixpkgs.nixlore.dev>
In-Reply-To: <420358@nixpkgs.nixlore.dev>
References: <420358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420358#issuecomment-3013196210
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My PR got reverted in [yetone/avante.nvim#2353](https://github.com/yetone/avante.nvim/pull/2353) with not much technical details so we should probably hold on the update (though it makes me sad).
> 
> @khaneliman does this PR work for your on macos ? in which case it might mean the darwin avante users had a cache issue.

I will draft for now and test on my laptop 

EDIT: Looks like I get the same error on my laptop. Gonna try just renaming the extension to `.so` in the `ln -s` install. 

EDIT: Yeah, that worked. Just use `.so` instead of `.dylib`
