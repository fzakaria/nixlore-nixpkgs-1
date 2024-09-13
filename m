From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: replace `stdenv.is` with `stdenv.hostPlatform.is`
Date: Fri, 13 Sep 2024 17:16:55 +0000
Message-ID: <341407.c2349519220@nixpkgs.nixlore.dev>
In-Reply-To: <341407@nixpkgs.nixlore.dev>
References: <341407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341407#issuecomment-2349519220
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also did `clangStdenv` and `gccStdenv`

There are also some cases of `buildStdenv`, `effectiveStdenv` and `originalStdenv`.
