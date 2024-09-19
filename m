From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] release-unfree: init
Date: Thu, 19 Sep 2024 00:49:41 +0000
Message-ID: <342529.c2359691687@nixpkgs.nixlore.dev>
In-Reply-To: <342529@nixpkgs.nixlore.dev>
References: <342529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342529#issuecomment-2359691687
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify… I have no particular attachment to or care for Aseprite. I’m not even the one who found this issue; @Kamillaova reported it in Matrix and I felt like it should be recorded somewhere more permanent. It’s just an example of a package whose terms expressly and with clear intent forbid this kind of redistribution, which also applies to the vast majority of `lib.licenses.unfree` packages. Building and testing is one thing, but if a package could be redistributed via a binary cache without legal issues, it would already be marked as `lib.licenses.unfreeRedistributable`. Redistributing `lib.licenses.unfree` stuff is a really big legal liability, since those are specifically the things marked as not being okay to redistribute.

I really appreciate the resources nix-community provides and don’t want to see that jeopardized by copyright issues. I thought it would have been a simple oversight and that me reporting it would be welcome. If that’s not the case, I’m sorry; I don’t want to cause conflict.
