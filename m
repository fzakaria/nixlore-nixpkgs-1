From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildMozillaMach: default to beacondb for location data
Date: Wed, 30 Apr 2025 21:11:30 +0000
Message-ID: <403150.c2843293125@nixpkgs.nixlore.dev>
In-Reply-To: <403150@nixpkgs.nixlore.dev>
References: <403150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403150#issuecomment-2843293125
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I was contemplating touching that when `geolocationSupport` is disabled, but I don't like all these flags to begin with.

I think we could deprecate them and tell people to use policies instead. But that's something for NixOS 25.11.
