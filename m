From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafanaPlugins: use API to generate plugins.nix
Date: Tue, 13 Feb 2024 09:46:54 +0000
Message-ID: <272033.c1940957126@nixpkgs.nixlore.dev>
In-Reply-To: <272033@nixpkgs.nixlore.dev>
References: <272033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272033#issuecomment-1940957126
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lukegb do you reckon there's a way forward with this change? Or do we need to scrape the license information somehow if we want to include the plugins?

We could also default the plugins to `unfree` and provide overrides
