From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-path: Deprecate `environment.defaultPackages` option
Date: Mon, 26 Aug 2024 04:09:18 +0000
Message-ID: <263295.c2309267932@nixpkgs.nixlore.dev>
In-Reply-To: <263295@nixpkgs.nixlore.dev>
References: <263295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263295#issuecomment-2309267932
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And if the config just simply won't build because the option is gone

To be clear, that's not really the main scenario to care about when it comes to defaults, they're called default for a reason. The scenario to care about is those who didn't put rsync into their configs because it was already included in the base system (and who aren't using the `rsyncd` module, I suppose) - or the analogous equivalent for other default packages.
