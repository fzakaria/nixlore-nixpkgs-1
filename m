From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.mkDerivation: improve performance of outputChecks
Date: Thu, 05 Dec 2024 20:43:02 +0000
Message-ID: <360725.c2521356408@nixpkgs.nixlore.dev>
In-Reply-To: <360725@nixpkgs.nixlore.dev>
References: <360725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360725#issuecomment-2521356408
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's the performance report from ofBorg: https://github.com/NixOS/nixpkgs/pull/360725/checks?check_run_id=33762898601

Ooh, thanks. That answers my question from the other PR. I didn't know this data is available there.

> Other than GC heap size going up, it looks better.

Yes, but that seems to be the exact opposite of the other PR as well. So this should even out well.
