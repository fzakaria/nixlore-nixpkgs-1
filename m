From: "kolmodin" <kolmodin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svtplay-dl: 4.109 -> 4.113
Date: Sat, 07 Jun 2025 21:01:54 +0000
Message-ID: <414562.c2953024600@nixpkgs.nixlore.dev>
In-Reply-To: <414562@nixpkgs.nixlore.dev>
References: <414562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414562#issuecomment-2953024600
X-GitHub-Login: kolmodin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rycee added the package 10 years ago and has updated it many times. He was the maintainer until 831e64bad4616a5be3281537c431087be2d372f8, but has still updated this package many times since then.

@rycee Do you usually test svtplay-dl before making a PR? Could the nix update script take care of the updates? It seems to run for svtplay-dl, but didn't do anything on the last run even though there was a new version out. Maybe the passthrough.update-script needs to be set.
Logs: https://nixpkgs-update-logs.nix-community.org/svtplay-dl/2025-06-02.log

I'm somewhat new to Nix, trying to understand how much work it is to maintain a package.
