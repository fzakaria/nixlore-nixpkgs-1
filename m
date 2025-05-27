From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-24.11] workflows: cleanup & refactor checkouts
Date: Tue, 27 May 2025 17:39:11 +0000
Message-ID: <410825.c2913404714@nixpkgs.nixlore.dev>
In-Reply-To: <410825@nixpkgs.nixlore.dev>
References: <410825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410825#issuecomment-2913404714
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to have broken the `cherry-pick-check` action: https://github.com/NixOS/nixpkgs/actions/runs/15269236231/job/42940716359?pr=411320

Edit: it appears to pass, probably because the first `git` call is output-redirected.
