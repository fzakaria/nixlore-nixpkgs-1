From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.csound-expression-typed: unbreak
Date: Sun, 03 Dec 2023 20:38:45 +0000
Message-ID: <271229.c1837593510@nixpkgs.nixlore.dev>
In-Reply-To: <271229@nixpkgs.nixlore.dev>
References: <271229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271229#issuecomment-1837593510
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will do. This does also enable some refactoring because the `csound-*` are on a monorepo on git, leading to only one single `fetchFromGitHub` expression being shared by all the overrides.
