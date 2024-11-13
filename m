From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lockfiles bloat the Nixpkgs tarball
Date: Wed, 13 Nov 2024 18:20:48 +0000
Message-ID: <327064.c2474400916@nixpkgs.nixlore.dev>
In-Reply-To: <327064@nixpkgs.nixlore.dev>
References: <327064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327064#issuecomment-2474400916
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We'd then have the issue that we'd be committing binary files instead of text files. Git is at its best when working with text, especially when resolving merge conflicts.

Generally, Cargo.lock files are updated in tandem with the corresponding package's version, so this should generally not be an issue. However, the other drawbacks mentioned mean that this is still nonetheless a bad idea.
