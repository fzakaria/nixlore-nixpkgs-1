From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/crowdsec: init
Date: Thu, 10 Jul 2025 08:42:17 +0000
Message-ID: <387625.c3056363076@nixpkgs.nixlore.dev>
In-Reply-To: <387625@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625#issuecomment-3056363076
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TornaxO7 I'm not sure there will be much go particular stuff that'll need addressing so you'll be just fine :slightly_smiling_face:
Yeah if you can take these changes on to your own fork & we can open a new PR referencing this one. Also just mention you're still learning the nix language & people will hopefully be extra clear in reviews.

My advice would be, make a new PR off master, and m0ustach3's fork as a remote, cherry pick the commits. Either start with `nixos/crowdsec: init module` skipping the add maintainer one, or pick all then remove that one in a rebase. (M0ustach3 is more than welcome to also be maintainer for the module but it's best these additions are made by the person & close to the time a PR is actually merged. It'd just be a quick PR after the main one is merged.)
Or if you'd prefer copy pasting the file and making a fresh commit would work. If you're making the fresh commit from the existing code you can add `Co-authored-by: M0ustach3 <37956764+M0ustach3@users.noreply.github.com>` for attribution.

I think overall this module is in a good spot, just needs a bit of final tweaking & testing.
