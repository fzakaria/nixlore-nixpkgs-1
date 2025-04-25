From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.accelerate: overrideCabal from GH
Date: Fri, 25 Apr 2025 08:13:04 +0000
Message-ID: <401552.c2829691651@nixpkgs.nixlore.dev>
In-Reply-To: <401552@nixpkgs.nixlore.dev>
References: <401552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401552#issuecomment-2829691651
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As you'll see, there's quite a few errors and deprecations -- I think I'd (personally) want the unstable version available in nixpkgs, even if its not the default. What do you think?

Deprecations don’t worry me and we are normally quite reluctant to do source overrides like this, but there are tons of compatibility errors in there including the template-haskell api so this is totally fine in this case.
