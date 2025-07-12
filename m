From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.getExe, writeTextFile, makeScriptWriter: allow `lib.getExe` to return the store path of bare scripts
Date: Sat, 12 Jul 2025 11:02:25 +0000
Message-ID: <424558.c3065068271@nixpkgs.nixlore.dev>
In-Reply-To: <424558@nixpkgs.nixlore.dev>
References: <424558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424558#issuecomment-3065068271
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with Emily. There's a distinction between an executable store path and a package using the standard paths, and doing special things to make them seem like the same thing only in some places and not in others seems like a recipe for more confusion, not less.
