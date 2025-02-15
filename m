From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonRelaxBuildDepsHook: init
Date: Sat, 15 Feb 2025 15:49:30 +0000
Message-ID: <382125.c2660978784@nixpkgs.nixlore.dev>
In-Reply-To: <382125@nixpkgs.nixlore.dev>
References: <382125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382125#issuecomment-2660978784
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, it seems like an enhancement that belongs to `pythonRelaxDepsHook`, since the `build-system` specification is essentially the same as the `dependency` specification in `pyproject.toml`.

How about naming it as, say, `pyprojectRelaxDepsHook`, so that we could gradually replace the current `pythonRelaxDepsHook`?
