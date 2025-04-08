From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnsprcy: fix updateScript
Date: Tue, 08 Apr 2025 06:31:23 +0000
Message-ID: <396938.c2785371119@nixpkgs.nixlore.dev>
In-Reply-To: <396938@nixpkgs.nixlore.dev>
References: <396938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396938#issuecomment-2785371119
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [..] causes the maintainers/scripts/update.nix script to fail when used with --argstr maintainer.

I'd guess the same applies when using the script with `--argstr package`. And maybe a more general command, since trofi also noticed the issue.
