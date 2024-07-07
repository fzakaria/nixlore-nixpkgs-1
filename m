From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: cleanup; move packages to `pkgs/by-name`; format via `nixfmt-rfc-style`
Date: Sun, 07 Jul 2024 16:42:22 +0000
Message-ID: <325128.c2212504608@nixpkgs.nixlore.dev>
In-Reply-To: <325128@nixpkgs.nixlore.dev>
References: <325128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325128#issuecomment-2212504608
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also driven by the will to fix issues when I see them, and I have my own personal rule. Here it is:

> If when I edit a Nix file to fix a specific problem AND if I see other issues within this file, I fix them in the same PR, but in different commits.

Basically, every time I edit a Nix file in a PR, it should be totally valid and following the current best practices at the end of the PR.
