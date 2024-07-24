From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: way-shell
Date: Wed, 24 Jul 2024 15:30:38 +0000
Message-ID: <329583.c2248311591@nixpkgs.nixlore.dev>
In-Reply-To: <329583@nixpkgs.nixlore.dev>
References: <329583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329583#issuecomment-2248311591
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What should be in pre and post hooks?

I was referring to the `installPhase`, if you set a phase manually, you should include `runHook pre<Phase>` and `runHook post<Phase>` at the beginning and end, as explained in https://nix.dev/tutorials/packaging-existing-software#phases-and-hooks

Anyway I gave it a go in #329677, perhaps you can take a look. `upower` must be enabled as a prerequisite so I create a small module for that as well.
