From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smc-fuzzer: init at 0-unstable-2020-12-23
Date: Tue, 06 Aug 2024 00:05:53 +0000
Message-ID: <332586.rc1704742003@nixpkgs.nixlore.dev>
In-Reply-To: <332586.rc1704711140@nixpkgs.nixlore.dev>
References: <332586@nixpkgs.nixlore.dev> <332586.rc1704711140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332586#discussion_r1704742003
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

I'm not a committer, so I don't know how they feel about it, but it doesn't make sense to me to bundle completely unrelated changes in one PR. Separating changes makes it easier to review and merge them too, as a minor alphabetical reordering like this one wouldn't need to wait for the main package commit to pass reviews.
