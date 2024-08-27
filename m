From: "71zenith" <71zenith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: add missing fonttools dependency
Date: Tue, 27 Aug 2024 20:04:07 +0000
Message-ID: <337512.c2313407008@nixpkgs.nixlore.dev>
In-Reply-To: <337512@nixpkgs.nixlore.dev>
References: <337512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337512#issuecomment-2313407008
X-GitHub-Login: 71zenith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad i probably should have left a comment in the first place.
This fixes a runtime error when im trying to change the font in an epub, calibre cannot locate the font even though its in the system. It does not explicitly say that fonttools is missing (or I have failed to notice if it says)
I looked into the arch package and it listed fonttools as the dependency.
