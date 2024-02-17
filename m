From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildMozillaMach: addon signing and sideloading fixes
Date: Sat, 17 Feb 2024 19:12:27 +0000
Message-ID: <269817.c1950286557@nixpkgs.nixlore.dev>
In-Reply-To: <269817@nixpkgs.nixlore.dev>
References: <269817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269817#issuecomment-1950286557
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of recent Firefox ESR versions, that is no longer the case! I don't remember off of the top of my head, but I think you need to use either Firefox Dsveloper Edition and/or LibreWolf now. The trace in the wrapper file should say which.

If you want a specific Firefox version, you'll need to override the settings for requiring signing and allowing sideloading, and recompile.
