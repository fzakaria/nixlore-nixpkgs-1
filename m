From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Undocumented setup hooks
Date: Sat, 14 Sep 2024 14:44:44 +0000
Message-ID: <341479.c2351016775@nixpkgs.nixlore.dev>
In-Reply-To: <341479@nixpkgs.nixlore.dev>
References: <341479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341479#issuecomment-2351016775
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Many of the setup hooks just "do something", but don't provide any config option. Is it really worth documenting those?

I think it is, though I'm interested in the opinions to the contrary. Setup hooks can introduce [surprising behavior](https://en.wikipedia.org/wiki/Principle_of_least_astonishment) (hopefully a good and wanted surprise, but still a surprise unless they already know about the hook). In my opinion, surprising behavior should always be documented.
