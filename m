From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.tree-sitter-orgmode: init at 1.3.2-1, luaPackages.orgmode: init at 0.3.61-1
Date: Sat, 16 Nov 2024 17:21:12 +0000
Message-ID: <356517.c2480673513@nixpkgs.nixlore.dev>
In-Reply-To: <356517@nixpkgs.nixlore.dev>
References: <356517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356517#issuecomment-2480673513
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > dont we need to still install the grammar though ? does the plugin need a C compiler to build the grammar (which is not good in nix) ?
> 
> Yes and yes.

Did you already test removing the dependency? Sorry, was just going off the release notes from upstream.
