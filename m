From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixpkgs-manual.lib-docs (aarch64-darwin)
Date: Wed, 11 Sep 2024 17:04:48 +0000
Message-ID: <339808.c2344225591@nixpkgs.nixlore.dev>
In-Reply-To: <339808@nixpkgs.nixlore.dev>
References: <339808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339808#issuecomment-2344225591
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, my error seems a *little* different:

Abbreviated from the linked issue: `error: cannot link '/nix/store/.tmp-link-...' to '/nix/store/.links/...': File exists`
vs above: `error: getting status of '/nix/store/.links': Operation not permitted`
