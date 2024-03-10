From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix hard-coded `sourceRoot` prefix for `fetchgit`-based `src`
Date: Sun, 10 Mar 2024 20:45:28 +0000
Message-ID: <294334.c1987356876@nixpkgs.nixlore.dev>
In-Reply-To: <294334@nixpkgs.nixlore.dev>
References: <294334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294334#issuecomment-1987356876
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~As for the *potentially affected* packages, #294068 has shown more than 5000+ rebuild on Linux and `stdenv` rebuild on Darwin. `nixpkgs-review` shows 55040 packages on my `x86_64-linux` NixOS laptop. I can paste them here if need be.~

Update: Not as many for this PR.
