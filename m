From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Racket compiler incorrectly filed under interpreters pkgs/development/interpreters/racket
Date: Sun, 23 Mar 2025 20:52:05 +0000
Message-ID: <392174.c2746439301@nixpkgs.nixlore.dev>
In-Reply-To: <392174@nixpkgs.nixlore.dev>
References: <392174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392174#issuecomment-2746439301
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also move it under `pkgs/by-name/ra/racket`.
That path contains no ambiguity, because it contains nothing!

Though this would probably also require that `minimal.nix` and `default.nix` be combined into one. (maybe with an optional override flag `isMinimal`)
Just an idea.
