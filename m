From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kabeljau: Disable on Darwin
Date: Sat, 21 Sep 2024 22:16:34 +0000
Message-ID: <343347.c2365338633@nixpkgs.nixlore.dev>
In-Reply-To: <343347@nixpkgs.nixlore.dev>
References: <343347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343347#issuecomment-2365338633
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can rebuild locally just fine with both `sandbox=true` and `sandbox=false`. This package isn't really broken as such... something weird is happening in the environment.

Darwin x86 or aarch64? I'm having the failures using nix-build -A kabeljau. (And it definitely crashes `nixpkgs-review`).
