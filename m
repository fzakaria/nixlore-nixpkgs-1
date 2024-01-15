From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] avidemux: make install path match rpath; fix runtime
Date: Mon, 15 Jan 2024 21:15:46 +0000
Message-ID: <281173.c1892772145@nixpkgs.nixlore.dev>
In-Reply-To: <281173@nixpkgs.nixlore.dev>
References: <281173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281173#issuecomment-1892772145
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LOL congratulations :) If you are motivated, in a 2nd thought perhaps it'd be perfect to have that `dontWrapQtApps` change be part of a separate commit in the PR - as it doesn't related to the main fix, and it was probably an issue before the package got broken.
