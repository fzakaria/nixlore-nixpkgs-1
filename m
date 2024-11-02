From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "NixOS `apply` script"
Date: Sat, 02 Nov 2024 00:21:38 +0000
Message-ID: <353030.r2411028350@nixpkgs.nixlore.dev>
In-Reply-To: <353030@nixpkgs.nixlore.dev>
References: <353030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353030#pullrequestreview-2411028350
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This bug seems pretty serious, was reproduced by multiple people, and was confirmed to be fixed by reverting that PR, so I’m going to merge to minimize the fallout. Hopefully we can get the `apply` script for 25.05, but if we still wanted to aim it for 24.11 during the freeze we should probably add a regression test for a bug of this severity.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
