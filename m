From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: add zizmor check and configuration
Date: Thu, 29 May 2025 16:40:52 +0000
Message-ID: <396451.c2919969283@nixpkgs.nixlore.dev>
In-Reply-To: <396451@nixpkgs.nixlore.dev>
References: <396451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396451#issuecomment-2919969283
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With the recent changes around running more checks via `treefmt` (#405684) and future changes about being able to run most of CI locally (#404466), we need to rethink the workflow part of this. Since this is static analysis of code, I think it would fit in with `treefmt` very nicely.

treefmt-nix is now shipping zizmor: https://github.com/numtide/treefmt-nix/pull/354
