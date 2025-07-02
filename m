From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox-guest-modules-mainline: init
Date: Wed, 02 Jul 2025 14:37:48 +0000
Message-ID: <421602.c3028131615@nixpkgs.nixlore.dev>
In-Reply-To: <421602@nixpkgs.nixlore.dev>
References: <421602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421602#issuecomment-3028131615
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don't know. I'm using the in-tree modules with Virtualbox 7, but I'm unable to test all functionality on my machine, e.g. shared folders or the clip board. There is probably more I am not aware of.
> 
> > I guess the best thing to do is to enable the in-tree modules by default and rename the out-of-tree modules, but not sure if it works just like that. So the users need to blacklist the in-tree modules when needed. Though, that might cause some mess for people using the out-of-tree modules. So this should get a fair note in the release notes. My approach providing both and letting the users choose allows a deprecation process, if that's wanted.
> 
> Before flipping things over as such, you should do the necessary research/testing. If the in-tree modules are still more limited, maybe enabling them is not the right call.

Works for me. Can we get in a package meanwhile? Any suggestions on the current approach?
