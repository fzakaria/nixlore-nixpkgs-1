From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: update
Date: Sat, 02 Dec 2023 21:10:35 +0000
Message-ID: <271429.c1837254245@nixpkgs.nixlore.dev>
In-Reply-To: <271429@nixpkgs.nixlore.dev>
References: <271429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271429#issuecomment-1837254245
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildNpmPackage doesn't support pnpm.

> I don't understand how to add these to the `overrides.nix` 🤔

That is a bit like constructing normal overlays. Never tried messing with deps. sorry.
