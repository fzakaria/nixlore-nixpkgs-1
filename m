From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xcrun breaks interactive applications
Date: Fri, 17 Jan 2025 13:16:28 +0000
Message-ID: <358795.c2598348641@nixpkgs.nixlore.dev>
In-Reply-To: <358795@nixpkgs.nixlore.dev>
References: <358795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358795#issuecomment-2598348641
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/usr/bin/xcrun` is Apple’s `xcrun`. It should invoke the one from Xcode or the command-line tools. If using that’s still not working, then the issue doesn’t seem related to `xcrun` (but, unfortunately, I’m at a loss right now what else could be the issue).
