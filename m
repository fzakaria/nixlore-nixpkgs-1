From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: default to lets encrypt production URL instead of null, mention lets encrypt staging URI
Date: Wed, 07 Feb 2024 09:56:54 +0000
Message-ID: <270221.c1931680490@nixpkgs.nixlore.dev>
In-Reply-To: <270221@nixpkgs.nixlore.dev>
References: <270221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270221#issuecomment-1931680490
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also only just noticing now, because it changes the accountHash, we essentially mass-renew any certificates on nixos-rebuild switch once while migrating to the new account directories.

Do we only renew it or request a new one? If we only renew them, I don't think that is a big issue.

> Anyone against reverting this for now and maybe giving it another go in the future?

It is already in [nixos-unstable-small](https://nixpk.gs/pr-tracker.html?pr=270221), so if we revert it now, anyone updating between now and when it lands in nixos-unstable gets this twice.

Also please if you want to do it, only revert the default value. I don't want to chase after the description change to get back in.

> Сan add information to release notes.

Please do if you already collected the details about this :)
