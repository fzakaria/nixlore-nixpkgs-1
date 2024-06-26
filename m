From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk: remove gnome_vfs & GConf
Date: Wed, 26 Jun 2024 11:36:04 +0000
Message-ID: <322599.c2191473968@nixpkgs.nixlore.dev>
In-Reply-To: <322599@nixpkgs.nixlore.dev>
References: <322599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322599#issuecomment-2191473968
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code looks good to me, as does the reasoning for removal, however my remaining concern is the fact that the flag now has different behavior, as it is no longer properly pulling in the GNOME 2 libraries when specified. This feels like the kind of thing that deserves a breaking change to completely rip out the GNOME 2 support if we are already partially removing it.

That aside, considering the mass rebuild, this likely needs to be retargeted to staging as opposed to master. Please follow the instructions set out in CONTRIBUTING.md (and make sure you follow them. I've made this mistake twice already) if you do retarget.
