From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: init mergeTypes
Date: Mon, 10 Feb 2025 14:24:36 +0000
Message-ID: <364620.r2605948755@nixpkgs.nixlore.dev>
In-Reply-To: <364620@nixpkgs.nixlore.dev>
References: <364620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364620#pullrequestreview-2605948755
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Reviewed together with @hsjobeki in a meeting, looking good now!

We'll need some guidelines/utilities for error handling in Nix at some point, for now we used `setType "merge-error" { error = "..."; }`

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
