From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra: add findcrypt extension
Date: Sat, 21 Sep 2024 18:58:42 +0000
Message-ID: <343256.c2365288483@nixpkgs.nixlore.dev>
In-Reply-To: <343256@nixpkgs.nixlore.dev>
References: <343256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343256#issuecomment-2365288483
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, apparently something got lost somewhere in translation, the `sha256-FSRuZtVEErEo4z134XRSsYcIccs/F41R2ydnBy+992o=` hash is for the latest commit `4699bce02b1aafa85ee4a7ab96d5dcbf0d7cc7eb` from `main` branch. Honestly, I have no idea how this could have happened, as the derivation built correctly before:
```
$ nix-build -E "with import <nixpkgs> {}; callPackage ./ghidra-findcrypt.nix {}"
/nix/store/x57w4yvacdqwzmw7hji3jr29fprmjwy0-findcrypt-11.0.3
```
I've updated this PR with correct hash for the `v3.0.1` release.
