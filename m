From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trunk-ng: 0.17.11 -> 0.17.16
Date: Mon, 12 Feb 2024 12:36:44 +0000
Message-ID: <276488.r1875147681@nixpkgs.nixlore.dev>
In-Reply-To: <276488@nixpkgs.nixlore.dev>
References: <276488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276488#pullrequestreview-1875147681
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm not too knowledgable about Nixpkgs and the direction that it should evolve to. That said my understanding for packages residing under `pkgs/by-name` was to avoid the need for edits in `pkgs/top-level/all-packages`.

I like the approach the [`meson` package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/me/meson/package.nix#L16-L18) has taken as it declares dependancies near the top of the file while not needing an entry in `all-packages.nix`.

Do people see value in making a similar change to `trunk-ng` in the scope of this PR?

Reviewed-by: afh <afh@users.noreply.github.com>
