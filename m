From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Clarify library dependent incluson criterion
Date: Tue, 15 Jul 2025 15:49:21 +0000
Message-ID: <425473.r3021061367@nixpkgs.nixlore.dev>
In-Reply-To: <425473@nixpkgs.nixlore.dev>
References: <425473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425473#pullrequestreview-3021061367
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. When the upstream library comes with an example program, or a test suite that can similarly serve as an example, are there reasons for why we should run this via `passthru.tests` as opposed to during the `checkPhase`?

Reviewed-by: jherland <jherland@users.noreply.github.com>
