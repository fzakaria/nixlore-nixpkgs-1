From: "bobdanek" <bobdanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us on nix-os unstable won't launch and maxes out system memory usage
Date: Tue, 07 Jan 2025 22:36:26 +0000
Message-ID: <371488.c2576359021@nixpkgs.nixlore.dev>
In-Reply-To: <371488@nixpkgs.nixlore.dev>
References: <371488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371488#issuecomment-2576359021
X-GitHub-Login: bobdanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here, on nixos-unstable with plasma 6.2.5, kernel 6.12.8. Rapid and severe memory leak.

I can also confirm that @philiptaron's [override](https://github.com/philiptaron/flock.nix/commit/3efc4cb8d3d79ff2ee084ec3d05d600f8c5eb82f) (from their above [comment](https://github.com/NixOS/nixpkgs/issues/371488#issuecomment-2576137536)) works for me as well.
