From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 9.1.0689 -> 9.1.0707
Date: Mon, 02 Sep 2024 21:26:19 +0000
Message-ID: <338683.c2325313500@nixpkgs.nixlore.dev>
In-Reply-To: <338683@nixpkgs.nixlore.dev>
References: <338683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338683#issuecomment-2325313500
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could go on top of `staging-next`, or to `master` after the cycle completes, because the `xxd` change is in the current cycle (https://github.com/NixOS/nixpkgs/pull/338840). That seems better than waiting several more weeks to get this security update to unstable users.
