From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.bash-language-server: Add shellcheck to bin path
Date: Tue, 06 Feb 2024 19:47:02 +0000
Message-ID: <285146.r1866180197@nixpkgs.nixlore.dev>
In-Reply-To: <285146@nixpkgs.nixlore.dev>
References: <285146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285146#pullrequestreview-1866180197
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Please refactor the package to use buildNpmPackage and fix this issue there https://github.com/NixOS/nixpkgs/issues/229475

Bash-language-server uses pnpm which we don't currently have tooling for (https://github.com/NixOS/nixpkgs/issues/231513). Thus it's impossible to build bash-language-server from source unless we vendor a `package-lock.json`.

Reviewed-by: dotlambda <dotlambda@users.noreply.github.com>
