From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix standalone on MacOS's system string is `arm64-apple-darwin` and not `aarch64-darwin`
Date: Sun, 04 May 2025 18:44:06 +0000
Message-ID: <401364.c2849361158@nixpkgs.nixlore.dev>
In-Reply-To: <401364@nixpkgs.nixlore.dev>
References: <401364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401364#issuecomment-2849361158
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/darwin-core does it mean every package now has to list a bunch of platform flavors whenever they'd like to target darwin? (If so, should this be handled in a centralized way, somehow - e.g. by populating meta.platforms with all flavors?)
