From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nebula: 1.9.4 -> 1.9.5
Date: Mon, 09 Dec 2024 00:38:21 +0000
Message-ID: <362508.c2526552768@nixpkgs.nixlore.dev>
In-Reply-To: <362508@nixpkgs.nixlore.dev>
References: <362508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362508#issuecomment-2526552768
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS tests succeed with `nix-build -A nixosTests.nebula`.

This fixes some issues with relaying and is otherwise a fairly minor update, so marking as a backport candidate.
