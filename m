From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: remove unused libsoup_2_4 dependency
Date: Wed, 16 Apr 2025 08:17:59 +0000
Message-ID: <399086.c2808778696@nixpkgs.nixlore.dev>
In-Reply-To: <399086@nixpkgs.nixlore.dev>
References: <399086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399086#issuecomment-2808778696
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No release in the past 4 years, i wonder whether that patch actually applies on the 1.2 version we have in nixpkgs... But that thing is so crusty and almost unused, it makes me almost want to drop it.
The only usages are:
- darktable
- ansel (a darktable fork, presumably doesn't work there either)
- gramps (this one is actually well-maintained, and upstream "strongly recomends" osm-gps-maps, so maybe not)
