From: "rrrnld" <rrrnld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: codexctl
Date: Sat, 20 Sep 2025 22:28:12 +0000
Message-ID: <394477.c3315298708@nixpkgs.nixlore.dev>
In-Reply-To: <394477@nixpkgs.nixlore.dev>
References: <394477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394477#issuecomment-3315298708
X-GitHub-Login: rrrnld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd just like to share that I managed to package it. It was a bit painful because I'm not very familiar with python packaging, but I was able to use it to downgrade my reMarkable 2. It's probably not in a state where it would be accepted as a pull request, but if anybody wants to base a more polished package off of it, feel free: https://github.com/rrrnld/nixpkgs-fork/tree/feat/remarkable-codexctl (or run it via `nix run github:rrrnld/nixpkgs-fork#codexctl`).
