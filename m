From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: add two parameters to genericBuild to control errors
Date: Sat, 20 Jul 2024 02:35:31 +0000
Message-ID: <328573.c2240874505@nixpkgs.nixlore.dev>
In-Reply-To: <328573@nixpkgs.nixlore.dev>
References: <328573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328573#issuecomment-2240874505
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be good to create a job set (using emacs-overlay's nix-community hydra maybe?) with `ignoreCompilationError = false` so that we know what packages are broken and fix them and finally flip the default value of `ignoreCompilationError`.
