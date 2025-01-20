From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github/labeler.yml: automatically add backport label for PRs touching `ci/`
Date: Mon, 20 Jan 2025 11:22:04 +0000
Message-ID: <374921.c2602157333@nixpkgs.nixlore.dev>
In-Reply-To: <374921@nixpkgs.nixlore.dev>
References: <374921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374921#issuecomment-2602157333
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and the [current action usage is already massive](https://github.com/NixOS/nixpkgs/actions/metrics/usage) since eval was moved from ofborg.

I have plans to save some of that by moving many of the simple checks (editorconfig, nixfmt, nixpkgs-vet, ... all those) into a single job. Imho that would both improve the output and save resources. Just didn't get to it, yet.
