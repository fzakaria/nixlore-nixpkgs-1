From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwritten style guides should be written
Date: Thu, 18 Dec 2025 08:13:53 +0000
Message-ID: <387072.c3668960650@nixpkgs.nixlore.dev>
In-Reply-To: <387072@nixpkgs.nixlore.dev>
References: <387072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-3668960650
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That is where the speed-up comes from: only running treefmt on the changed files.
> 
> that's exactly how pre-commit (or its rewrite prek) works. the only moment of caution would be not to use `treefmt-nix`'s check, because it adds the entire repo in the store: [numtide/treefmt-nix@`5b4ee75`/module-options.nix#L276](https://github.com/numtide/treefmt-nix/blob/5b4ee75aeefd1e2d5a1cc43cf6ba65eba75e83e4/module-options.nix#L276)

Would the git-hooks.nix work?
