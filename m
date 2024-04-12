From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: override enabled tesseract languages with the in paperless configured ones
Date: Fri, 12 Apr 2024 10:20:49 +0000
Message-ID: <303388.r1996422559@nixpkgs.nixlore.dev>
In-Reply-To: <303388@nixpkgs.nixlore.dev>
References: <303388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303388#pullrequestreview-1996422559
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Why not simply override `ocrmypdf` in the paperless pkg, [like so](https://github.com/erikarvstedt/nixpkgs/commit/3d804ec78ce86a91e7d96410cc65d58c88100104)?

Maybe keep the `pkg = cfg.package`  variable. It shortens some complex expressions, also the diff from this PR gets much smaller. Medium preference.
