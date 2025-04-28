From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: libsoup_2_4 is needed for the maps module. Fixes #402543
Date: Mon, 28 Apr 2025 16:49:29 +0000
Message-ID: <402569.c2835874763@nixpkgs.nixlore.dev>
In-Reply-To: <402569@nixpkgs.nixlore.dev>
References: <402569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402569#issuecomment-2835874763
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder - darktable doesn't have any references to libsoup left, yet osm-gps-maps breaks if it is removed. In that case, wouldn't it make more sense to add the libsoup to osm-gps-maps propagation?
