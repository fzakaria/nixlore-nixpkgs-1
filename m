From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-dbusmock: backport test fix for bluez 5.79
Date: Wed, 27 Nov 2024 10:32:45 +0000
Message-ID: <359455.c2503513235@nixpkgs.nixlore.dev>
In-Reply-To: <359455@nixpkgs.nixlore.dev>
References: <359455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359455#issuecomment-2503513235
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may just want to disable the tests entirely. I found them to be very unreliable https://github.com/treebeardtech/nbmake/issues/129
