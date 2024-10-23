From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k8sgpt: 0.3.30 -> 0.3.41; move to by-name
Date: Wed, 23 Oct 2024 10:27:08 +0000
Message-ID: <348479.c2431666588@nixpkgs.nixlore.dev>
In-Reply-To: <348479@nixpkgs.nixlore.dev>
References: <348479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348479#issuecomment-2431666588
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven’t reviewed this PR but I just wanted to clarify a little:

> In a future PR where k8sgpt is already in by-name and you make a version bump for example, you can use the nixpkgs-merge-bot to merge it yourself.

This only applies to automatic version bumps by @r-ryantm. Currently a committer’s approval is required for all human‐authored changes, so a PR like this one would not be eligible at this time even if the package was already in `pkgs/by-name`. Allowing package maintainers to merge automatic updates to `pkgs/by-name` packages is a very restrictive trial programme and can’t be used for anything other than trivial automatic version bumps.
