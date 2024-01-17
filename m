From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.image-nvim: correct magick dependency
Date: Wed, 17 Jan 2024 08:46:31 +0000
Message-ID: <279564.c1895347450@nixpkgs.nixlore.dev>
In-Reply-To: <279564@nixpkgs.nixlore.dev>
References: <279564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279564#issuecomment-1895347450
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this is the part I dont get. It should depend on whatever lua neovim is using, by default luajit.
> 
> Also if we dont test this, it's bound to happen again. The current fix makes no sense, we pull luajitPackages even when using lua5.3 ?

I agree with you. I have no idea whether this fix actually makes the lua package works.
The only known benefit that it has, is "unbreak" the lua package so that the vim one is allowed to be instanciated along with its proper patch.

What is the context in which a user would be using one of the `luaPackages` ? Can they be used as independent applications ?
