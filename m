From: "Anifyuli" <Anifyuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Orange Data Mining getting permission problem in Add-on installation
Date: Mon, 21 Oct 2024 13:35:40 +0000
Message-ID: <350125.c2426706983@nixpkgs.nixlore.dev>
In-Reply-To: <350125@nixpkgs.nixlore.dev>
References: <350125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350125#issuecomment-2426706983
X-GitHub-Login: Anifyuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I some idea for this problems, but I can't sure it can run or not
- Packaging Orange add-on as Nix derivation.
- Creating conda environmet to installing add-on and make sure Orange can access it.

I try install `conda` from Nixpkgs before using Orange from Nixpkgs and it can't run because can't get Qt platform stuff from `conda-shell`. So, what should I do with it?
