From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphviz: remove libjpeg dependency
Date: Mon, 07 Apr 2025 20:53:36 +0000
Message-ID: <396902.c2784603357@nixpkgs.nixlore.dev>
In-Reply-To: <396902@nixpkgs.nixlore.dev>
References: <396902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396902#issuecomment-2784603357
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that `gd` still handles JPEG via `libjpeg`, I don't think the stated motivation from the tracking issue applies (still exposed to the same code, still the same rebuild impact). If there is no real cost, I prefer to avoid gratuitous complications for the eventual porting to upstream-supported platforms. (There are some Nix/Nixpkgs-on-native-Windows efforts making progress from time to time, even if as downstream forks)

If there is another motivation, I'd like it to be added to the tracking issue.
