From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildMozillaMach: default to beacondb for location data
Date: Wed, 30 Apr 2025 21:08:40 +0000
Message-ID: <403150.c2843286907@nixpkgs.nixlore.dev>
In-Reply-To: <403150@nixpkgs.nixlore.dev>
References: <403150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403150#issuecomment-2843286907
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`geo.provider.use_geoclue` is still true by default, right? So this is just a fallback?
