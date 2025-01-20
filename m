From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: disable leak detection in test suite
Date: Mon, 20 Jan 2025 11:53:56 +0000
Message-ID: <375214.c2602223610@nixpkgs.nixlore.dev>
In-Reply-To: <375214@nixpkgs.nixlore.dev>
References: <375214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375214#issuecomment-2602223610
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"and it makes the test suite for nanobind abort"

The package build fails for nanobind because this leak detection catches leaks in jax backend when finalizing the library.
