From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less: Fix withSecure regression
Date: Sun, 03 Nov 2024 21:20:32 +0000
Message-ID: <352298.r2411945918@nixpkgs.nixlore.dev>
In-Reply-To: <352298@nixpkgs.nixlore.dev>
References: <352298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352298#pullrequestreview-2411945918
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This triggers 419 rebuilds. Should we move this to staging?

Changes LGTM. `withSecure` works as it should

Edit: I asked in the Staging matrix chat and this should be good to go!

Reviewed-by: Scrumplex <Scrumplex@users.noreply.github.com>
