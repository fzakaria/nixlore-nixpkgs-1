From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_Hyprlock_0.6.2_=E2=86=92_0.7.0?=
Date: Mon, 24 Feb 2025 20:27:47 +0000
Message-ID: <384805.c2679570101@nixpkgs.nixlore.dev>
In-Reply-To: <384805@nixpkgs.nixlore.dev>
References: <384805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384805#issuecomment-2679570101
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a nix noob - How come the version is still 0.6.2 in the [unstable search](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=hyprlock)?

Changes affected by PRs end up in `nixos-unstable` only after they've been built by https://hydra.nixos.org. Due to the number of PRs/changes that happen, that usually takes a few days.

Here's a useful tool to check the status of a PR:
https://nixpk.gs/pr-tracker.html
