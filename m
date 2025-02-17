From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go, buildGoModule: default to 1.24
Date: Mon, 17 Feb 2025 09:09:59 +0000
Message-ID: <381448.c2662483891@nixpkgs.nixlore.dev>
In-Reply-To: <381448@nixpkgs.nixlore.dev>
References: <381448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381448#issuecomment-2662483891
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I usually prefer to wait for `.1` but if you're happy to deal with any issues that turn up I don't object to merging.

We should decide and document a process here, I'm tired of having the same discussions on every release (not with you @zowoq, in general). We have packages in need of the newer Go version (see https://github.com/NixOS/nixpkgs/pull/382567) and some candidates that frequently break on update. We should try to align here so the process is clear to everyone and we have less friction during maintenance. I'll try write something up. :)
