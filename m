From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imhex darwin
Date: Sat, 27 Jul 2024 06:25:47 +0000
Message-ID: <330303.c2253823298@nixpkgs.nixlore.dev>
In-Reply-To: <330303@nixpkgs.nixlore.dev>
References: <330303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330303#issuecomment-2253823298
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this PR, @pcasaretto, that's very helpful!

I tried add `darwin.apple_sdk_11_0.frameworks.System` to the `buildInputs`, unfortunately that did not resolve the current issue with `otool` and `libSystem`; it seems we need to dig deeper…

While work continues on the libSystem issue a few minor notes on this PR:

* Could you please split the commits into two: one for the darwin specific bits and one for the refactoring changes
* I suggest to make the commit message for the former `imhex: add support for darwin` and for the latter `imhex: refactor`.1

─────
1 Thanks for the kudos in the commit message, very much appreciated 🙏 Although from a project perspective that provides little value to others. In case you wanted to show appreciation for my help with this maybe you'd like to return the favor and have a look at [the work that I'm doing in nixpkgs](https://github.com/NixOS/nixpkgs/pulls/afh) and provide feedback and support? 🙂
