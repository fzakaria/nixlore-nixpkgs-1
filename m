From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] libsoup_2_4: Rename from libsoup
Date: Tue, 03 Dec 2024 10:44:55 +0000
Message-ID: <360908.c2514189822@nixpkgs.nixlore.dev>
In-Reply-To: <360908@nixpkgs.nixlore.dev>
References: <360908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360908#issuecomment-2514189822
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, we have to do something about it. I see two options: Either add overrides for these packages in configuration-nix.nix or in cabal2nix. I assume @sternenseemann has an opinion on what’s right here.

I mean in theory we don’t even know if the Haskell packages build with the newer libsoup.
