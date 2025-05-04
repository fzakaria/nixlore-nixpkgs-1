From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] defaultPkgConfigPackages.orte: drop
Date: Sun, 04 May 2025 14:48:21 +0000
Message-ID: <404127.r2813487166@nixpkgs.nixlore.dev>
In-Reply-To: <404127@nixpkgs.nixlore.dev>
References: <404127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404127#pullrequestreview-2813487166
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

openmpi moved from the ORTE runtime environment to PRRTE with the switch from version 4 to 5. It makes sense that `orte.pc` is not present anymore.

Reviewed-by: markuskowa <markuskowa@users.noreply.github.com>
