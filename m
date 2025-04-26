From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.discourse: fix eval
Date: Sat, 26 Apr 2025 11:58:12 +0000
Message-ID: <401991.c2832061789@nixpkgs.nixlore.dev>
In-Reply-To: <401991@nixpkgs.nixlore.dev>
References: <401991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401991#issuecomment-2832061789
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marking as draft as it breaks discourse.passthru.tests:

https://github.com/NixOS/nixpkgs/blob/9d47e86d189f6f431560a4e6821b608ffea3120d/pkgs/servers/web-apps/discourse/default.nix#L436-L440
