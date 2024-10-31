From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6.wrapQtAppsHook: add `qtwayland` to `propagatedBuildInputs`
Date: Thu, 31 Oct 2024 01:22:23 +0000
Message-ID: <352419.c2448812508@nixpkgs.nixlore.dev>
In-Reply-To: <352419@nixpkgs.nixlore.dev>
References: <352419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352419#issuecomment-2448812508
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it is hard to figure out if the package just had qtwayland because of this or because it genuinely needs it to compile.

I suspect there are extremely few users of the Qt Wayland Compositor API in‐tree, maybe even zero. But `nixpkgs-review` and `git log` can answer these questions.
