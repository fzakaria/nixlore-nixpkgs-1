From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [python-updates] python3Packages.gradio-client: 0.5.0 -> 0.7.3
Date: Thu, 14 Dec 2023 23:53:18 +0000
Message-ID: <274322.c1857007097@nixpkgs.nixlore.dev>
In-Reply-To: <274322@nixpkgs.nixlore.dev>
References: <274322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274322#issuecomment-1857007097
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> google-cloud-cpp = disable-warnings-if-gcc13 (callPackage ../development/libraries/google-cloud-cpp { });

This is due to `disable-warninigs-if-gcc13` settings `env.NIX_CFLAGS_COMPILE`, as well as the derivation itself. https://github.com/NixOS/nixpkgs/pull/268097#issuecomment-1848776664

> do you prefer PRs or is it more normal/preferred to push directly to python-updates?

If you are confident about the change, you can push it there.
