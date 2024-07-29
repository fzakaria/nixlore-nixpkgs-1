From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Typst preview
Date: Mon, 29 Jul 2024 16:01:12 +0000
Message-ID: <330827.c2256312481@nixpkgs.nixlore.dev>
In-Reply-To: <330827@nixpkgs.nixlore.dev>
References: <330827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330827#issuecomment-2256312481
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are some tools/ecosystem which haven't migrated yet to tinymist, typst preview is still functional, and tinymist isn't a drop-in replacement for typst-preview, so I think it would make sense to keep it around for some time still.

This is a drop-in replacement, I'm using it every day.

> Since Typst is relatively new, the ecosystem is moving fast, and removing "obsolete" tools from the repo as soon as there is a better alternative means breaking people's workflow very often.

So is `nixpkgs`. You need to accommodate to the tool you're using, not the other way around.

You can use it by using `nixpkgs` at a commit (e.g., ee348b461b984104c15b4acbd0ec10649f03d50f) where it was available using the Nix mechanism (custom input + overlay). The package is deprecated and it won't be added back, sorry (see https://github.com/Enter-tainer/typst-preview).
