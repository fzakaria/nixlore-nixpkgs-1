From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: libsoup_2_4 is needed for the maps module. Fixes #402543
Date: Mon, 28 Apr 2025 21:29:53 +0000
Message-ID: <402569.c2836761560@nixpkgs.nixlore.dev>
In-Reply-To: <402569@nixpkgs.nixlore.dev>
References: <402569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402569#issuecomment-2836761560
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just opened #402648 as an alternative fix, that way we don't have to add libsoup back to more things and updating osm-gps-map to newer libsoup becomes easier.
