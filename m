From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pg_net: 0.16.0 -> 0.18.0
Date: Sun, 06 Jul 2025 09:48:03 +0000
Message-ID: <422848.c3041258219@nixpkgs.nixlore.dev>
In-Reply-To: <422848@nixpkgs.nixlore.dev>
References: <422848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422848#issuecomment-3041258219
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@steve-chavez could you have a look at multiple issues regarding pg_net + pg 18 here?

1. We currently need `-Wno-error=missing-variable-declarations` (for the error see the commit message of the 2nd commit).
2. Build failure on Darwin, see the error logs in the collapsed details in https://github.com/NixOS/nixpkgs/pull/422848#issuecomment-3041256269
