From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedimint: 0.3.2-rc.0 -> 0.3.2
Date: Fri, 19 Jul 2024 12:32:18 +0000
Message-ID: <326693.c2239038801@nixpkgs.nixlore.dev>
In-Reply-To: <326693@nixpkgs.nixlore.dev>
References: <326693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326693#issuecomment-2239038801
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CI eval fails because `clang12Stdenv` is an _alias_ of `llvmPackages_12.stdenv`. Aliases are disabled in CI
