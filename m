From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apostrophe: fix latex rendering by providing local mathjax
Date: Mon, 23 Sep 2024 09:17:14 +0000
Message-ID: <343902.c2367650267@nixpkgs.nixlore.dev>
In-Reply-To: <343902@nixpkgs.nixlore.dev>
References: <343902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343902#issuecomment-2367650267
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without mathjax, the output will be less featureful since pandoc uses just unicode. Seems fine as a stop-gap solution maybe. We could also just inject mathjax from the nix store via `--mathjax=${store}`, but maybe let's wait to hear back from upstream?
