From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: disallow setting config in specialArgs of evalModules
Date: Mon, 24 Mar 2025 08:55:26 +0000
Message-ID: <391101.c2747348843@nixpkgs.nixlore.dev>
In-Reply-To: <391101@nixpkgs.nixlore.dev>
References: <391101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391101#issuecomment-2747348843
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I gave up on this - [#391017 (comment)](https://github.com/NixOS/nixpkgs/pull/391017#issuecomment-2734943374)
> 

That's very unfortunate. 

It seems that you can use `specialArgs` to shadow the internals `config` and  `options` (and other stuff?) 
Which is exactly what these are doing. 

I'll have a look and think how we can get rid of that behavior, because i think this kind of implicitness is a little bit bad.

I created an issue to track:
https://github.com/NixOS/nixpkgs/issues/392659
