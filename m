From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.13.8 -> 2.14.3
Date: Wed, 14 May 2025 22:06:18 +0000
Message-ID: <396195.c2881694920@nixpkgs.nixlore.dev>
In-Reply-To: <396195@nixpkgs.nixlore.dev>
References: <396195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396195#issuecomment-2881694920
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The comment should be updated and `vscode-extensions.ms-dotnettools.csdevkit` needs to be bumped (if there is a newer version compatible with `libxml2.so.16`), or marked as broken. cc @GGG-KILLER

If possible I'd prefer that the previous libxml version is kept, as this is a very critical extension for all .NET developers in NixOS and the impact of marking it as broken would be huge.

There is no new version afaik since @r-ryantm has already updated the package to the latest version.
