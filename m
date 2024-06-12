From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubioath-flutter: add darwin support
Date: Wed, 12 Jun 2024 20:39:42 +0000
Message-ID: <291598.c2163860122@nixpkgs.nixlore.dev>
In-Reply-To: <291598@nixpkgs.nixlore.dev>
References: <291598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291598#issuecomment-2163860122
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not _super_ excited about this, because it isn't a from-source build. How much effort would it be to do a from-source build for Darwin? I guess that maybe the Flutter infrastructure in nixpkgs isn't there yet?
> 
> Failing that, please split the two derivations into a linux.nix and a darwin.nix and rather than putting two quite different things into the same file. This does maybe run the risk that the Darwin version will get out of sync with the Linux variant, though.

I agree with all that. You should also be concerned whether the tools like `nixpkgs-update` and `nix-update` will still be able to find the correct version and hashes to update. I'm closing this as OP didn't respond in more than 3 months, and there is a merge conflict.
