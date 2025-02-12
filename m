From: "sanderhollaar" <sanderhollaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] widevine-cdm: add aarch64 support
Date: Wed, 12 Feb 2025 13:29:34 +0000
Message-ID: <343393.c2653719274@nixpkgs.nixlore.dev>
In-Reply-To: <343393@nixpkgs.nixlore.dev>
References: <343393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343393#issuecomment-2653719274
X-GitHub-Login: sanderhollaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How did you overlay the changes from this PR on your config?

I copied `pkgs/by-name/wi/widevine-cdm/` to a local checkout of `nixpkgs`, branch `nixpkgs-unstable`, and edited `all-packages.nix` as per this pull request.
