From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gcc: move version iteration out of all-packages.nix
Date: Tue, 07 Nov 2023 09:57:51 +0000
Message-ID: <265934.c1798176998@nixpkgs.nixlore.dev>
In-Reply-To: <265934@nixpkgs.nixlore.dev>
References: <265934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265934#issuecomment-1798176998
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Normally I would not merge changes to gcc at this point in the release cycle, but this one has no effect on eval.

It will also make it easier to backport any changes that happen after branch-off if necessary.
