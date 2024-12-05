From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPgrxExtension: allow --package flag in cargo pgrx package
Date: Thu, 05 Dec 2024 19:40:57 +0000
Message-ID: <362172.c2521248934@nixpkgs.nixlore.dev>
In-Reply-To: <362172@nixpkgs.nixlore.dev>
References: <362172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362172#issuecomment-2521248934
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that for regular rust packages, there is a `cargoBuildFlags` argument, which is used in the setup hook. This seems to be frequently used elsewhere for `--package`, too.

I think we should support the same instead, since we override the buildPhase here.
