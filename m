From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchYarnBerryDeps: init
Date: Tue, 22 Apr 2025 06:49:20 +0000
Message-ID: <399404.c2820238869@nixpkgs.nixlore.dev>
In-Reply-To: <399404@nixpkgs.nixlore.dev>
References: <399404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399404#issuecomment-2820238869
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It _should_ be handled by nix-update, doesn't mean it currently is. I don't know about the specifics of pgadmin, but general support for yarnBerryFetcher in nix-update will be needed for the other packages anyways (nix-update should look at the `offlineCache.berryVersion` attribute to determine which fetcher to use to update the offlineCache hash), and most of what I could see in the pgadmin update script was related to generating the lockfile.
