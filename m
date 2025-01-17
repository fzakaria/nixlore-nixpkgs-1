From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {buildRustCrate, defaultCrateOverrides}: remove
Date: Fri, 17 Jan 2025 00:31:53 +0000
Message-ID: <373744.c2597185457@nixpkgs.nixlore.dev>
In-Reply-To: <373744@nixpkgs.nixlore.dev>
References: <373744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373744#issuecomment-2597185457
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original premise was that this smelled like dead code of a builder that nobody within Nixpkgs uses for anything.

If it's actively used in this way, I'd rather keep it in Nixpkgs too.

This fact should be clearly documented though and I think the same people who maintain crate2nix should maintain that code.
