From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube: 6.0.4 -> 6.3.3
Date: Tue, 26 Nov 2024 09:14:54 +0000
Message-ID: <358194.c2500072292@nixpkgs.nixlore.dev>
In-Reply-To: <358194@nixpkgs.nixlore.dev>
References: <358194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358194#issuecomment-2500072292
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does look like the NixOS test is failing.
You're right that the package is buildable, producing outputs and all, but those outputs seem to contain a peertube that's broken when you run it.
The NixOS test and NixOS module don't seem to do anything outlandish, and they don't seem to configure anything related to transcription. It's the test that protects users from a broken package, and while tests are technically internal, that does not diminish their importance.
Did you perhaps run peertube in a different way? Then it would be good to look at any differences between your configuration and that which is provided by the NixOS peertube module and the test.
