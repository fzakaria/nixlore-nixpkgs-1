From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.fiat: drop
Date: Sun, 06 Apr 2025 21:32:54 +0000
Message-ID: <396145.c2781683192@nixpkgs.nixlore.dev>
In-Reply-To: <396145@nixpkgs.nixlore.dev>
References: <396145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396145#issuecomment-2781683192
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Dropping the package could still be the right move, as it seems no one used this package? At least, I can't see any matches in the nixpkgs issue tracker, and I can't find any other references on GitHub via grep.app.

I was able to find a few matches across GitHub: https://github.com/search?q=coqPackages.fiat&type=code

> If you'd like me to try to upgrade `fiat`, then I can still give it a spin 😄

I don't have a strong opinion, I am certainly not using this. But if we can get rid of python2 without making others potentially unhappy... I'd rather do that (?). But tbh, as soon as this becomes any harder than needed, I'd just forget about it.
