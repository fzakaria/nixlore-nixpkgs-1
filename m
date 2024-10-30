From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.orbax-checkpoint: 0.6.4 -> 0.10.2
Date: Wed, 30 Oct 2024 22:22:12 +0000
Message-ID: <347112.c2448568232@nixpkgs.nixlore.dev>
In-Reply-To: <347112@nixpkgs.nixlore.dev>
References: <347112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347112#issuecomment-2448568232
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be nicer if `meta.changelog` were `https://github.com/google/orbax/blob/${src.rev}/checkpoint/CHANGELOG.md`.

Sure. I have used `v${version}` because `rev` contains the `refs/tags` prefix.
