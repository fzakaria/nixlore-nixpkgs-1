From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: add `zerocallusedregs` hardening flag, add `pkgsExtraHardening` package set
Date: Sun, 21 Jan 2024 05:14:34 +0000
Message-ID: <274089.c1902514265@nixpkgs.nixlore.dev>
In-Reply-To: <274089@nixpkgs.nixlore.dev>
References: <274089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274089#issuecomment-1902514265
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you'll need to add `pkgsExtraHardening` to this list: https://github.com/NixOS/nixpkgs/blob/28dbc86c498e4da9a4e44949e82a583627273319/pkgs/top-level/release-attrpaths-superset.nix#L50

EDIT: Yeah, that let ofborg continue to do its thing on my test PR: https://github.com/NixOS/nixpkgs/pull/282387
