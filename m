From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Bump all* JDK packages
Date: Sun, 18 Feb 2024 01:22:55 +0000
Message-ID: <286267.c1950711282@nixpkgs.nixlore.dev>
In-Reply-To: <286267@nixpkgs.nixlore.dev>
References: <286267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286267#issuecomment-1950711282
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This eval issue really is more annoying than expected...

The issue is that in some cases, not all of the variants exist, so it fails to evaluate. However things like the package itself, `java-packages.nix`, and `all-packages.nix` hard-code the assumption that it does exist.
