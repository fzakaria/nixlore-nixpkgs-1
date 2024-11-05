From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ant: 1.10.11 -> 1.10.15, add update script
Date: Tue, 05 Nov 2024 04:07:20 +0000
Message-ID: <353301.c2456189270@nixpkgs.nixlore.dev>
In-Reply-To: <353301@nixpkgs.nixlore.dev>
References: <353301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353301#issuecomment-2456189270
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python312Packages.textnets` no longer fails when I rebase onto `master`. It also [used to fail on Hydra](https://hydra.nixos.org/build/277272787) until [an hour ago (as of writing)](https://hydra.nixos.org/build/277279206).
