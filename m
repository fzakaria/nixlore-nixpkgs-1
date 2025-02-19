From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: input-leap missing `qtwayland` buildInput
Date: Wed, 19 Feb 2025 19:41:58 +0000
Message-ID: <353774.c2669594285@nixpkgs.nixlore.dev>
In-Reply-To: <353774@nixpkgs.nixlore.dev>
References: <353774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353774#issuecomment-2669594285
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my branch - but one caveat is that you need to use different `callPackage` invocations for either Qt 5 or Qt 6, due to the tooling.

https://github.com/shymega/input-leap/tree/shymega/feat-nix-support

If anyone has ideas to clean this up a little for Nixpkgs, please reach out to me.
