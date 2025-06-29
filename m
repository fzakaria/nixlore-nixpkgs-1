From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.11] linux-firmware: fix eval
Date: Sun, 29 Jun 2025 10:03:59 +0000
Message-ID: <420950.c3016517355@nixpkgs.nixlore.dev>
In-Reply-To: <420950@nixpkgs.nixlore.dev>
References: <420950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420950#issuecomment-3016517355
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eval jobs are technically done, they are just waiting for the target run (which never passed, so they will just timeout after a few minutes and then pass). Thus, merging.
