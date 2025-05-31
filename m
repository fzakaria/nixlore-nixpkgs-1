From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [Backport release-24.11] Firefox (beta, devedition): update to 140.b2
Date: Sat, 31 May 2025 04:12:35 +0000
Message-ID: <412533.c2924213015@nixpkgs.nixlore.dev>
In-Reply-To: <412533@nixpkgs.nixlore.dev>
References: <412533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412533#issuecomment-2924213015
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas @zimbatm @booxter @colemickens @Scrumplex @jopejoe1 

I'm in favor of removing `firefox-beta-bin` and `firefox-devedition-bin`. What do you think?

We used to need the Dev Edition to develop extensions, but that's not necessary anymore. edolstra was also opposed to introducing unstable packages to nixpkgs. https://github.com/NixOS/nixpkgs/pull/16860
