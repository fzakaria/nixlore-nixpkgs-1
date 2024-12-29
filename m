From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: 1.7.5 -> 1.7.6
Date: Sun, 29 Dec 2024 19:09:15 +0000
Message-ID: <369121.rc1899179656@nixpkgs.nixlore.dev>
In-Reply-To: <369121.patch.ae4bba9b33c7@nixpkgs.nixlore.dev>
References: <369121@nixpkgs.nixlore.dev> <369121.patch.ae4bba9b33c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369121#discussion_r1899179656
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md

Can you please don't mess with other release note entries? It would be fine to be done in a separate PR, but mixing those fixes all in one PR makes it difficult to review.
