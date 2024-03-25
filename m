From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: MediaWiki
Date: Mon, 25 Mar 2024 14:26:07 +0000
Message-ID: <298902.c2018127681@nixpkgs.nixlore.dev>
In-Reply-To: <298902@nixpkgs.nixlore.dev>
References: <298902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298902#issuecomment-2018127681
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I'm misunderstanding, but according to this code, `install.php`'s second arg is `admin`:
https://github.com/NixOS/nixpkgs/blob/526d051b128b82ae045a70e5ff1adf8e6dafa560/nixos/modules/services/web-apps/mediawiki.nix#L620

and per upstream docs (https://www.mediawiki.org/wiki/Manual:Install.php#Arguments), the `install.php` takes two args, the name of the wiki and the name of the administrative user.

I don't think the upstream docs are outdated either, this matches the upstream script: https://gerrit.wikimedia.org/r/plugins/gitiles/mediawiki/core/+/refs/tags/1.41.0/maintenance/install.php#50

Where is `Wiki` coming from?
