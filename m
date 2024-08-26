From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{mautrix,matrix-nio}: add `withOlm` flags
Date: Mon, 26 Aug 2024 14:55:53 +0000
Message-ID: <336901.c2310418204@nixpkgs.nixlore.dev>
In-Reply-To: <336901@nixpkgs.nixlore.dev>
References: <336901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336901#issuecomment-2310418204
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve pushed a change that restores the `optional-dependencies` but should hopefully still maintain all the desired properties; please take a look. I can also just unconditionally disable the Olm‐related tests if people would prefer to not do anything at all weird here, but it makes me a little uneasy given that Hydra is not going to flag up any issues with those configurations.
