From: "Industrial" <Industrial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] code-cursor: with-extensions
Date: Fri, 11 Jul 2025 11:35:32 +0000
Message-ID: <424272.c3061939085@nixpkgs.nixlore.dev>
In-Reply-To: <424272@nixpkgs.nixlore.dev>
References: <424272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424272#issuecomment-3061939085
X-GitHub-Login: Industrial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why won't you make it a passthru instead, like `python3.withPackages` or `emacs.pkgs.withPackages`? Also hyphens aren't used outside of original (or normalized) package names

I'm not sure. I copied the approach from https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/with-extensions.nix . Did I do it wrong?
