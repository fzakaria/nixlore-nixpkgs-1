From: "josch" <josch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.img2pdf: 0.4.4 -> 0.5.0
Date: Wed, 01 Nov 2023 16:33:31 +0000
Message-ID: <264119.c1789277243@nixpkgs.nixlore.dev>
In-Reply-To: <264119@nixpkgs.nixlore.dev>
References: <264119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264119#issuecomment-1789277243
X-GitHub-Login: josch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Last time I interacted with upstream they appreciated our bug reports.

While upstream still very much appreciates bug reports, these test case failures are very likely just because different versions of imagemagick decide to do things differently and I often do not find the time to track down where imagemagick started doing things differently and why and if that's a problem of how the tests are set up or a new bug in imagemagick.

So if you are in doubt, just disable the failing tests.

If you want to help, please help bisecting imagemagick to see where it started behaving differently. Thank you!
