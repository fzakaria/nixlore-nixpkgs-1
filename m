From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-edit: 0-unstable-2024-04-15 -> 1.0.0-alpha.1
Date: Tue, 06 Aug 2024 13:39:32 +0000
Message-ID: <329686.c2271322718@nixpkgs.nixlore.dev>
In-Reply-To: <329686@nixpkgs.nixlore.dev>
References: <329686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329686#issuecomment-2271322718
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does that mean the version in package.nix should be epoch-1.0.0-alpha.1 ?

If we are using the tag, I think the version should be "1.0.0-alpha.1".  As I understand it, "epoch" is just the name for this incarnation of COSMIC, the one written in Rust and not part of GNOME, so I don't think that needs to be part of the version.  (But I could be wrong.)
