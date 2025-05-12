From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/stage-2-init: support nosuid/nodev mount options for /nix/store
Date: Mon, 12 May 2025 09:23:11 +0000
Message-ID: <406184.c2871738467@nixpkgs.nixlore.dev>
In-Reply-To: <406184@nixpkgs.nixlore.dev>
References: <406184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406184#issuecomment-2871738467
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, i am happy with the state this is in now! I believe this is in a good spot where documentation and code quality is both reasonable. Happy to get reviews.

This still needs release notes, but because this is now *definitely* breaking (removed option module) it needs to wait for branch-off. It was almost certainly fine before, but @leona-ya communicated they were not willing to risk it (entirely fair).
