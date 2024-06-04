From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: remove myself from "code ownership" and 2.3 maintenance
Date: Tue, 04 Jun 2024 12:08:01 +0000
Message-ID: <314065.c2147372673@nixpkgs.nixlore.dev>
In-Reply-To: <314065@nixpkgs.nixlore.dev>
References: <314065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314065#issuecomment-2147372673
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix-eval-jobs has been pinned to a specific nix version for a long time. There is no need test this when upgrading the current default nix version. I already test this when releasing a new nix-eval-jobs version anyway.

fwiw this is probably also about checking if any code in here causes issues with a new Nix.

Btw I'm sorry, I missed

> @Ma27 are you still maintaining nix in nixpkgs or not?

in the other PR!

For now I'd say I'm out. PR will follow. Will revisit if Lix is released eventually and the packaging is shared[1].
Btw this means someone else needs to also take care of `nixVersions.git`.

[1] I heard rumors about Meson being merged downstream.
