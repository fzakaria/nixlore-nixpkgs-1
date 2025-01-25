From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] incus: 6.8.0 -> 6.9.0
Date: Sat, 25 Jan 2025 19:05:18 +0000
Message-ID: <376767.c2614068238@nixpkgs.nixlore.dev>
In-Reply-To: <376767@nixpkgs.nixlore.dev>
References: <376767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376767#issuecomment-2614068238
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, nice. The x86 test passed in ofborg. Built both x86 and aarch64 tests locally.

Cherry-pick error is known, as I had to manually resolve the conflict in package.nix
