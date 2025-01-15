From: "tharakadesilva" <tharakadesilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xcrun breaks interactive applications
Date: Wed, 15 Jan 2025 22:48:40 +0000
Message-ID: <358795.c2594093621@nixpkgs.nixlore.dev>
In-Reply-To: <358795@nixpkgs.nixlore.dev>
References: <358795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358795#issuecomment-2594093621
X-GitHub-Login: tharakadesilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `xcodebuild` isn’t provided by default.

Hmm.. That's interesting... Thanks @reckenrode, let me take a look again!

What about `xcrun`. Does it make sense the use the Apple provided one rather than the patching that we are doing right now? If so, is there a way to do it?

> Is the issue that the native tool is picking up the environment variables and doing the wrong thing?

I did a diff between `env` and tried to unset things, but that didn't kick in, let me keep playing around with it.
