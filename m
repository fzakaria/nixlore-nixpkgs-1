From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enableAllTerminfo: re-add unbroken contour
Date: Wed, 27 Nov 2024 12:17:04 +0000
Message-ID: <359542.c2503728419@nixpkgs.nixlore.dev>
In-Reply-To: <359542@nixpkgs.nixlore.dev>
References: <359542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359542#issuecomment-2503728419
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe, currently this discrepancy breaks the test for enableAllTerminfo, not fixing it would lead me to not having it on my system and watching it.

When I added this feature I did not quite realize how volatile packages are, but we are here now, seems to be only a few times per release though.
