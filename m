From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nuget-to-nix: Generated file not formatted
Date: Sat, 30 Nov 2024 23:32:10 +0000
Message-ID: <358025.c2509477075@nixpkgs.nixlore.dev>
In-Reply-To: <358025@nixpkgs.nixlore.dev>
References: <358025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358025#issuecomment-2509477075
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood any apprehensions about converting the output of `fetch-deps` to JSON?
Iirc we don't have anything that's actually dynamic in it so it should be a 1:1 conversion.
I plan to do it if you give the ok.

About the points you were worried about:

1. Mirror support: we could have an array of urls where we can get the package from instead of a single URL.

2. RIDs could be added as an attribute and we filter through their value (or absence) when building.
