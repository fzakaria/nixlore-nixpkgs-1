From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: --add-flags arguments now properly escaped
Date: Sun, 13 Apr 2025 05:37:45 +0000
Message-ID: <397604.c2799687646@nixpkgs.nixlore.dev>
In-Reply-To: <397604@nixpkgs.nixlore.dev>
References: <397604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397604#issuecomment-2799687646
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't meaningfully test this on my machine.

There are too many packages. It just crashes my PC.

What would be the best way of leveraging existing CI infrastructure to test this change against all the packages it causes rebuild for?

I can run nix flake check -Lv on nixpkgs, and test random packages in isolation by using overrideAttrs on their nativeBuildInputs, but thats about the most I can do on my personal machine.

I also can only test changes on x86_64-linux on my machine. It would be nice to run this on all systems to find out for sure.
