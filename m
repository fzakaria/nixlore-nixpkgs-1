From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix nix develop
Date: Mon, 09 Dec 2024 19:29:50 +0000
Message-ID: <363672.c2529198400@nixpkgs.nixlore.dev>
In-Reply-To: <363672@nixpkgs.nixlore.dev>
References: <363672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363672#issuecomment-2529198400
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tests.stdenv` are fine, `nix develop -f. hello` breaks before this commit and is fixed after. LGTM.
