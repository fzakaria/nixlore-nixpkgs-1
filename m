From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openmw: 0.48.0 -> 0.49.0
Date: Mon, 07 Jul 2025 17:53:34 +0000
Message-ID: <422562.c3046067257@nixpkgs.nixlore.dev>
In-Reply-To: <422562@nixpkgs.nixlore.dev>
References: <422562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422562#issuecomment-3046067257
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as tes3mp is concerned, however, it looks like this custom OSG is causing issues. I haven’t tested, but something along the line of (in `openmw.nix`) `(openmw.override { openscenegraph = openscenegraph; }).overrideAttrs` might do the trick.
