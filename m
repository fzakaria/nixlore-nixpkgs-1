From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papi: 7.0.1 -> 7.1.0
Date: Wed, 07 May 2025 21:39:18 +0000
Message-ID: <404624.r2823271899@nixpkgs.nixlore.dev>
In-Reply-To: <404624@nixpkgs.nixlore.dev>
References: <404624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404624#pullrequestreview-2823271899
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nixpkgs-review` happy, nixos x86_64.

On aarch64-linux, the tests for `tasty-papi` fail: `Failed to add counter TOT_INS: Permission level does not permit operation [-15]`, but I guess that'll be a platform thing and the nix sandbox lacking the privileges.

Reviewed-by: risicle <risicle@users.noreply.github.com>
