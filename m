From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: add arch64-linux support
Date: Thu, 03 Jul 2025 19:37:19 +0000
Message-ID: <422060.c3033401218@nixpkgs.nixlore.dev>
In-Reply-To: <422060@nixpkgs.nixlore.dev>
References: <422060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422060#issuecomment-3033401218
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a quick test on an `aarch64-linux` Debian 12 VM with Home Manager installed. I was able to do:

```
$ nix build .#sparrow
$ nix profile install .#sparrow
$ sparrow-desktop --net testnet
```

I was able to import my testnet wallet using my 12 word phrase and load transactions and see the balance.  (I use this passphrase in unit tests and it is checked in to repos on GitHub. It looks like someone drained my testnet wallet because of this 🤣)

What else should I test before approving this PR?
