From: "danjl1100" <danjl1100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-audit: 0.20.1 -> 0.21.0
Date: Sat, 02 Nov 2024 21:57:32 +0000
Message-ID: <352474.c2453182013@nixpkgs.nixlore.dev>
In-Reply-To: <352474@nixpkgs.nixlore.dev>
References: <352474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352474#issuecomment-2453182013
X-GitHub-Login: danjl1100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks good testing on aarch64-darwin on a V4 Cargo.lock lockfile, identical behavior as on x86_64-linux.

But I guess the merge is still blocked on ofborg running it on aarch64-darwin..?
