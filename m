From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flac: 1.4.3 -> 1.5.0; modernize derivation
Date: Thu, 13 Feb 2025 18:30:08 +0000
Message-ID: <381219.r2615910454@nixpkgs.nixlore.dev>
In-Reply-To: <381219@nixpkgs.nixlore.dev>
References: <381219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381219#pullrequestreview-2615910454
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The diff looks good to me, however I am unable to verify that it compiles due to [a hash mismatch problem in the `openssl` package on the `staging` branch](https://github.com/NixOS/nixpkgs/pull/372733#issuecomment-2657418418).

**Edit**: Apparently that is fixed, could you rebase?

Reviewed-by: ruuda <ruuda@users.noreply.github.com>
