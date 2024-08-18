From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta: warn about misinterpreted *Array variables
Date: Sun, 18 Aug 2024 21:20:23 +0000
Message-ID: <335110.c2295395103@nixpkgs.nixlore.dev>
In-Reply-To: <335110@nixpkgs.nixlore.dev>
References: <335110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335110#issuecomment-2295395103
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also a sentiment: I think we have only very limited tools for overriding the behaviour of `check-meta.nix` (basically, the various `allowXPredicate`s) and of `setup.sh`, so I'd be wary of changing the meaning of old APIs or of removing over warning. With all the legacy crap in place I can take a modern day Nixpkgs and `callPackage` an ancient pytorch (fill in the name) expression and it'll take only so much pain to get it to work. I like that. I think the "breaking willy-nilly" post elaborates this well, if you ignore the attacks. Just that nobody will pay for the chore of maintaining this ugly mess, so we've little choice but to prune and keep it clean
