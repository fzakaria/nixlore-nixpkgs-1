From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phosh: 0.41.1 -> 0.44.0, phoc: 0.41.0 -> 0.44.0, squeekboard: 1.41.0 -> 1.43.1
Date: Sun, 03 Nov 2024 20:53:37 +0000
Message-ID: <347307.c2453573595@nixpkgs.nixlore.dev>
In-Reply-To: <347307@nixpkgs.nixlore.dev>
References: <347307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347307#issuecomment-2453573595
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@donovanglover, in the test logs it says there was a problem with `phosh-mobile-settings`.

It was looking for the text ["Tweak advanced mobile settings"](https://github.com/donovanglover/nixpkgs/blob/3a7155f3633998db8589b1afcd8304b2e387bf83/nixos/tests/phosh.nix#L76) to appear on screen, after typing ["mobile setting"](https://github.com/donovanglover/nixpkgs/blob/3a7155f3633998db8589b1afcd8304b2e387bf83/nixos/tests/phosh.nix#L70) at the home screen.

Do those steps work for you? Perhaps some strings need to be updated in the tests?
