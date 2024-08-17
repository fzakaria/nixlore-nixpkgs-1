From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nix: 2.18 -> 2.24
Date: Sat, 17 Aug 2024 20:15:29 +0000
Message-ID: <335342.c2294973504@nixpkgs.nixlore.dev>
In-Reply-To: <335342@nixpkgs.nixlore.dev>
References: <335342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335342#issuecomment-2294973504
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > nix-doc should have its plugin turned off entirely. it's not required if `:doc` knows how to do lambdas, which I've heard rumours has been implemented in some cppnix version?
> > 
> > 
> > How does one verify that it works? We could otherwise also pin it to an old version and leave it to its maintainers to fix it.
> 
> I am the upstream maintainer of nix-doc. The purpose of the plugin is to provide a builtins.doc that makes up for the missing ability to get lambda documentation with `:doc`. This functionality is unnecessary since we put it in lix and then nix later also implemented it. So I'm not going to update the plugin for 2.24 because that's pointless. The correct move is to just turn off the plugin. The rest of nix-doc never depended on nix to begin with, and works fine.

It looks like it works, but only tested lightly.
