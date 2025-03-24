From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ytermusic: return cargo.lock to git version
Date: Mon, 24 Mar 2025 21:39:02 +0000
Message-ID: <390235.r2711738558@nixpkgs.nixlore.dev>
In-Reply-To: <390235@nixpkgs.nixlore.dev>
References: <390235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390235#pullrequestreview-2711738558
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
┏━ 4 Errors: 
┃ error: builder for '/nix/store/zl5vnqbm4izxnfwcy5krlnb6xl9685id-source.drv' failed with exit code 1
┃ error: build of '/nix/store/zl5vnqbm4izxnfwcy5krlnb6xl9685id-source.drv' on 'ssh-ng://rosetta-builder' failed: hash mismatch in fixed-output derivation '/nix/store/zl5vnqbm4izxnfwcy5krlnb6xl9685id-source.drv':
┃          specified: sha256-B4qey0ibBCc0BDObxgE8wR9fIERKF38EMxYPrS73b/I=
┃             got:    sha256-nu/vedQNs5TgCG1v5qwwDTnFTyXCS2KnLVrnEhCtzCs=
┃ error: builder for '/nix/store/n9hm7y8ks62dhi4gm9hsmp9ba46p678f-source.drv' failed with exit code 1
┃ error: build of '/nix/store/n9hm7y8ks62dhi4gm9hsmp9ba46p678f-source.drv' on 'ssh-ng://rosetta-builder' failed: hash mismatch in fixed-output derivation '/nix/store/n9hm7y8ks62dhi4gm9hsmp9ba46p678f-source.drv':
┃          specified: sha256-B4qey0ibBCc0BDObxgE8wR9fIERKF38EMxYPrS73b/I=
┃             got:    sha256-nu/vedQNs5TgCG1v5qwwDTnFTyXCS2KnLVrnEhCtzCs=
```
Something odd is going on here.
