From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mimir-2.16.0 (Darwin only)
Date: Tue, 15 Apr 2025 02:57:35 +0000
Message-ID: <398744.c2803624496@nixpkgs.nixlore.dev>
In-Reply-To: <398744@nixpkgs.nixlore.dev>
References: <398744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398744#issuecomment-2803624496
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it might be the `-static` flag.

https://github.com/NixOS/nixpkgs/blob/2631b0b7abcea6e640ce31cd78ea58910d31e650/pkgs/by-name/mi/mimir/package.nix#L54

Similar issue for the `earthly` package from 4 years back.

https://github.com/NixOS/nixpkgs/issues/135693

Looks like something with 2.16.0 triggered the issue?
