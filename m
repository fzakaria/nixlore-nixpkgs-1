From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.postgresql.*: fix eval
Date: Mon, 20 Jan 2025 13:40:38 +0000
Message-ID: <375292.r2562423867@nixpkgs.nixlore.dev>
In-Reply-To: <375292@nixpkgs.nixlore.dev>
References: <375292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375292#pullrequestreview-2562423867
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Didn't run, just eye-balled. LGTM.

We should think about extracting some of that logic into maybe a set of utility functions for those postgresql tests. But that's not for here, not for now.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
