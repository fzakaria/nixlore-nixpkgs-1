From: "victorhooi" <victorhooi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qtwayland 5.15.14
Date: Mon, 15 Jul 2024 16:36:37 +0000
Message-ID: <327403.c2228928467@nixpkgs.nixlore.dev>
In-Reply-To: <327403@nixpkgs.nixlore.dev>
References: <327403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327403#issuecomment-2228928467
X-GitHub-Login: victorhooi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh - you're right - it is probably the urh package then. I really love how attentive and helpful people are with fixing things in nixpkgs =).

It was just confusing because I saw this line in the output:

```
error: 1 dependencies of derivation '/nix/store/py0d5ds7ngl5qi1qclzxhl93wj8l374z-darwin-system-24.11.20240714.693bc46+darwin4.5ce8503.drv' failed to build
```

Hence I just assumed it was nix-darwin. But is that a bit of a red herring? (I'm a nix newbie, so always keen to learn)

Also - is there any way to manually apply patches/PRs like https://github.com/NixOS/nixpkgs/pull/327406?

Or should I just wait for it to get merged, and then pushed out to the Nixpkgs unstable channel?

(I was using https://status.nixos.org/ to give me an idea of when a commit might be available - I get the impression that there is some gap between when it's actually merged, versus available in nixpkgs).
