From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xcrun breaks interactive applications
Date: Wed, 15 Jan 2025 23:39:22 +0000
Message-ID: <358795.c2594154772@nixpkgs.nixlore.dev>
In-Reply-To: <358795@nixpkgs.nixlore.dev>
References: <358795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358795#issuecomment-2594154772
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about `xcrun`. Does it make sense the use the Apple provided one rather than the patching that we are doing right now? If so, is there a way to do it?

Apple’s `xcrun` and `xcodebuild` are non-free, but they’re also not available publicly. The only source we have is the one we’re using, which is a third party reimplementation.
