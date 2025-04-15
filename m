From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimir: Fix Darwin builds.
Date: Tue, 15 Apr 2025 22:19:14 +0000
Message-ID: <398755.c2807656310@nixpkgs.nixlore.dev>
In-Reply-To: <398755@nixpkgs.nixlore.dev>
References: <398755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398755#issuecomment-2807656310
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's correct. Go will link against glibc by default, but unless you're using C deps disabling cgo is the typical way you switch to statically linked.
