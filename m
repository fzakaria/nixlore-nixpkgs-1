From: "cduong-a" <cduong-a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lima: failed to find lima-guestagent on macOS after 1.1.1
Date: Thu, 10 Jul 2025 00:49:57 +0000
Message-ID: <419596.c3054691282@nixpkgs.nixlore.dev>
In-Reply-To: <419596@nixpkgs.nixlore.dev>
References: <419596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419596#issuecomment-3054691282
X-GitHub-Login: cduong-a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a solution for people using `nix profile` (and not NixOS) ?

```
nix profile list

Index:              16
Flake attribute:    legacyPackages.aarch64-darwin.colima
Locked flake URL:   github:NixOS/nixpkgs/1fd8bada0b6117e6c7eb54aad5813023eed37ccb
Store paths:        /nix/store/14gc1k6154rkb872w4r4qi9rin820pzw-colima-0.8.1

Index:              18
Flake attribute:    legacyPackages.aarch64-darwin.lima-additional-guestagents
Locked flake URL:   github:NixOS/nixpkgs/9807714d6944a957c2e036f84b0ff8caf9930bc0
Store paths:        /nix/store/4vvp06nrhfpgsgr9hdvxqyn4lv2r287j-lima-additional-guestagents-1.1.1 
```

I think I've got all the dependencies installed, run `colima delete`, and still get the following warning when I do `colima start`:

```
WARN[0000] Failed to resolve the guest agent binary for "x86_64"  error="guest agent binary could not be found for Linux-x86_64 (Hint: try installing `lima-additional-guestagents` package)"
```
