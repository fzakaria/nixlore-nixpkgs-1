From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {python313Packages.pyliblo,raysession}: drop
Date: Fri, 20 Jun 2025 19:01:07 +0000
Message-ID: <418499.r2947066895@nixpkgs.nixlore.dev>
In-Reply-To: <418499@nixpkgs.nixlore.dev>
References: <418499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418499#pullrequestreview-2947066895
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @orivej @Toboi – apparently RaySession currently fails to launch on unstable?

Dropping `pylibio` entirely and packaging the fork both seem like sensible options, depending on whether we’re keeping RaySession and whether the functionality in Carla is valuable. Let’s wait a bit to hear back about RaySession.

You’ll need to add a `throw` to `python-aliases.nix`.
