From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smc-fuzzer: init at 0-unstable-2020-12-23
Date: Sat, 10 Aug 2024 15:42:01 +0000
Message-ID: <332586.rc1712665023@nixpkgs.nixlore.dev>
In-Reply-To: <332586.rc1704711140@nixpkgs.nixlore.dev>
References: <332586@nixpkgs.nixlore.dev> <332586.rc1704711140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332586#discussion_r1712665023
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

> That's fair, and I'd approve either solution anyway. We should really have a CI check for a sorted `all-packages.nix` (or better yet: no `all-packages.nix` at all!) so contributors don't need to worry about it.

This is also a good point you're right
