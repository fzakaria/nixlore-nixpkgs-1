From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.10.0 -> 0.10.1
Date: Wed, 24 Jul 2024 21:16:24 +0000
Message-ID: <329637.c2248913270@nixpkgs.nixlore.dev>
In-Reply-To: <329637@nixpkgs.nixlore.dev>
References: <329637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329637#issuecomment-2248913270
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage I'm surprised to see a difference in package build failures on the same platform between your review and mine.
> What could be a plausible explanation for that?

The sqlite package is very flaky on darwin. Especially if you tried building them all at once.
If you build them one after the other, it works fine.
