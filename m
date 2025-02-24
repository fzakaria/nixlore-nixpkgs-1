From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: 2.0.0-unstable-2024-09-29 -> 2.0.0-unstable-2025-02-20
Date: Mon, 24 Feb 2025 11:50:47 +0000
Message-ID: <383982.c2678188690@nixpkgs.nixlore.dev>
In-Reply-To: <383982@nixpkgs.nixlore.dev>
References: <383982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383982#issuecomment-2678188690
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll build and test this on Linux wayland today, but if someone could build and test on Darwin as well that would be much appreciated.

@xyven1: Builds on both Darwin architectures, see the `nixpkgs-review` results above (I cross compiled for `x86_64-darwin`). I also did a quick check of basic functionality under `aarch64-darwin`, which seemed fine.
