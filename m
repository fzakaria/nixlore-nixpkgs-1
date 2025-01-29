From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.corePlugins: init
Date: Wed, 29 Jan 2025 13:15:15 +0000
Message-ID: <377743.c2621627214@nixpkgs.nixlore.dev>
In-Reply-To: <377743@nixpkgs.nixlore.dev>
References: <377743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377743#issuecomment-2621627214
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > IMO this is way too overkilled. Let's add the one we find the most important and go with that.
> 
> The amount of stars already gets fetched, so there is nothing to implement on updater's side https://github.com/PerchunPak/nixpkgs-updaters-library/blob/d1445781f274f1f71e589eea1a3cc5804c695245/example/vim-plugins/output.json#L15

Sure, but still...
The goal is to catch an insidious packaging mistake from our side. I think that the added benefit of deterministically fetching the top n plugins from GitHub is marginal at best.
Let's put 15 plugins in there if we want to. That should be more than enough.

Now, if it's a 2-3 lines of nix solution, why not, but I feel like KISS is fine here.
