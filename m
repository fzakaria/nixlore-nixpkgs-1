From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql on darwin with tests enabled
Date: Mon, 06 Jan 2025 17:54:23 +0000
Message-ID: <371242.c2573619207@nixpkgs.nixlore.dev>
In-Reply-To: <371242@nixpkgs.nixlore.dev>
References: <371242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371242#issuecomment-2573619207
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I daily drive `x86_64-darwin` for now and don’t think there are any plans to kill it off soon, but of course it does have a limited lifespan as a platform that gets anything like the level of support it currently does. If/when Rosetta 2 goes away we won’t be able to build packages for the platform any more, so that will probably be fatal, and since we track the same target OS version across `x86_64-darwin` and `aarch64-darwin`, the last OS release that supports Intel going out of support will also likely be the end (even if we let them diverge again, it’ll very much be a legacy platform by then and won’t benefit from `aarch64-darwin` fixes to the same extent). It’s possible that usage will drop low enough before that point that we decommission it sooner, but I wouldn’t expect that to happen in the next 2–3 years.

Thankfully NixOS will most likely continue to run pretty well on Intel Macs even after that!
