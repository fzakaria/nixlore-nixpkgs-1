From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: split pgo profile generation into separate drv
Date: Tue, 24 Dec 2024 10:21:19 +0000
Message-ID: <283585.c2560951914@nixpkgs.nixlore.dev>
In-Reply-To: <283585@nixpkgs.nixlore.dev>
References: <283585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283585#issuecomment-2560951914
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was superseded by https://github.com/NixOS/nixpkgs/pull/284387.

It could still be worth pursuing this idea however as this would gain us the ability to cache the profile and e.g. re-use it and generally strikes me as a cleaner solution than building firefox twice in a single drv.
