From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: update to webkitgtk_4_1 where possible
Date: Thu, 17 Apr 2025 07:08:44 +0000
Message-ID: <398999.c2812003067@nixpkgs.nixlore.dev>
In-Reply-To: <398999@nixpkgs.nixlore.dev>
References: <398999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398999#issuecomment-2812003067
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A quick spot-check of a rebuilt eclipse on top of a cherry-pick of this commit shows that basic webkit functionality (browsing javadocs in pop-up windows) appears to work fine. Is there something more specific you were concerned about that warrants a deeper investigation before merging?

The update should be fine on anything that still compiles and does not use webRTC functionality. I don't use eclipse anymore, personally, and that was one of the more popular packages in here so i wanted a maintainer to check.
