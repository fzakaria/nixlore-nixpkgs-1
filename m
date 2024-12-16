From: "zvolin" <zvolin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: fix read out of range on aarch64 16k pages builds
Date: Mon, 16 Dec 2024 11:16:00 +0000
Message-ID: <365364.c2545337693@nixpkgs.nixlore.dev>
In-Reply-To: <365364@nixpkgs.nixlore.dev>
References: <365364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365364#issuecomment-2545337693
X-GitHub-Login: zvolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, tested youtube and slack huddles and everything works, undrafting.
I think my issue with youtube was with the sound handling as I was testing before with `nix run .#chromium` in nixpkgs rather than by including chromium in my nixos config, which applies asahi overlay magic with sound drivers etc.
