From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1password cli stuck on read
Date: Tue, 04 Mar 2025 19:05:20 +0000
Message-ID: <373415.c2698628200@nixpkgs.nixlore.dev>
In-Reply-To: <373415@nixpkgs.nixlore.dev>
References: <373415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373415#issuecomment-2698628200
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, no that still doesn't work for me. Same error messages as before.

I tried using:

```console
$ nix shell --impure github:nixos/nixpkgs/ba487dbc9d04e0634c64e3b1f0d25839a0a68246#_1password-gui
$ 1password --version
8.10.60-4.BETA
$ op --version
2.30.3
```

Did anything else change for you in the meantime?
I wonder whether it is a combination with something in my environment (biometry is the last message I see).
