From: "TYTheBeast" <TYTheBeast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnxsim: init at 0.4.36
Date: Sun, 14 Sep 2025 15:50:06 +0000
Message-ID: <376133.c3289644589@nixpkgs.nixlore.dev>
In-Reply-To: <376133@nixpkgs.nixlore.dev>
References: <376133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376133#issuecomment-3289644589
X-GitHub-Login: TYTheBeast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@osbm Any updates on this? I managed to build the derivation that acairncross shared with
```nix
  pyproject = true;
  build-system = [setuptools];
```

Added to the derivation file, but I've yet to make it work in a devshell. It would be awesome to land the library on Nixpkgs such that anyone may use it to then package the various W-Okada RVC Voice Changer forks (e.g. [Deiteris' W-Okada fork](https://docs.aihub.gg/realtime-voice-changer/local/deiteris-w-okada-fork/)); I'd already intended to see if I could package it myself, but found myself stuck at onnxsim for a good while.
