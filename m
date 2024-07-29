From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pprintpp: drop nose dependency
Date: Mon, 29 Jul 2024 12:09:04 +0000
Message-ID: <330705.c2255759784@nixpkgs.nixlore.dev>
In-Reply-To: <330705@nixpkgs.nixlore.dev>
References: <330705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330705#issuecomment-2255759784
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `excludes` to skip those files, although I think that we should certainly source this from GitHub, as there are patches even beyond the last release (0.4.0, which this is behind).

I think switching to the fork and giving it a `0.4.0-unstable-YYYY-MM-DD` version is the best option, given that the upstream maintainer showed intent to merge its changes but then never got around to it; that’s approval enough for me. We could drop our existing patches and this new one, although it might be preferable to keep some of your changes if they allow running tests that are disabled in the fork.
