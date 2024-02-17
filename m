From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensubdiv: add Metal support
Date: Sat, 17 Feb 2024 06:15:53 +0000
Message-ID: <286053.c1949769549@nixpkgs.nixlore.dev>
In-Reply-To: <286053@nixpkgs.nixlore.dev>
References: <286053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286053#issuecomment-1949769549
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be `opensubdiv`. See https://search.nixos.org/packages?channel=23.11&show=opensubdiv&from=0&size=50&sort=relevance&type=packages&query=opensubdiv

And no, it's not up to the merger to do the nitpick. There are rules (even if I don't like the word) to follow, and if your PR doesn't match them it will be closed at some point.

We require contributors to be very precise and careful with those details so that the ci in place on Github is able to trigger the build and tests related to the package you're trying to update.

I've edited myself the PR title, could you make sure your commit message match it too ?
