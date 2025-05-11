From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Sun, 11 May 2025 14:34:01 +0000
Message-ID: <282798.c2869903076@nixpkgs.nixlore.dev>
In-Reply-To: <282798@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#issuecomment-2869903076
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> based on my thoughts above: separate PR would be safer.

@eclairevoyant I’m not sure what you mean — to clarify, by “split this PR” I meant just removing the `fetchCargoVendor` changes from here, I didn’t ever mention doing a treewide. (Unless you were talking about an earlier comment of yours, not the treewide part?)
