From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossia-score: init at 3.2.3
Date: Tue, 28 May 2024 18:50:14 +0000
Message-ID: <315409.c2135904787@nixpkgs.nixlore.dev>
In-Reply-To: <315409@nixpkgs.nixlore.dev>
References: <315409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315409#issuecomment-2135904787
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would be pretty nice! I think you would have to have a `.nix` file very similar to the one you're currently contributing, with two main differences:

- use `src = ./.;` (or `src = ../.;` if from a subdirectory) instead of using `fetchFromGitHub ...`
- you'll have to import nixpkgs since it would be a separate repo

You could use `https://github.com/cachix/install-nix-action` to install Nix for your GitHub action.
