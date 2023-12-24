From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.bindgenHook: allow overriding clang
Date: Sun, 24 Dec 2023 10:11:56 +0000
Message-ID: <276390.c1868481219@nixpkgs.nixlore.dev>
In-Reply-To: <276390@nixpkgs.nixlore.dev>
References: <276390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276390#issuecomment-1868481219
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found this related PR: https://github.com/NixOS/nixpkgs/pull/233815

What's going to be interesting is how one could use [`mkCc`](https://github.com/NixOS/nixpkgs/blob/db1b6cc5d60993c05a54b02433852ee024408c3a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix#L53) automatically when overriding the clang version on darwin.
