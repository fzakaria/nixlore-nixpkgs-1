From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] actual-server: 25.1.0 -> 25.3.1; adapt to git repo restructuring
Date: Sat, 08 Mar 2025 19:09:16 +0000
Message-ID: <386680.c2708450986@nixpkgs.nixlore.dev>
In-Reply-To: <386680@nixpkgs.nixlore.dev>
References: <386680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386680#issuecomment-2708450986
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's maintainer's opinion that matters. So if @PatrickDaG prefers the copy-only-server-package approach, then I'm happy to close this PR in favor of https://github.com/NixOS/nixpkgs/pull/386354.

I indeed have checked for the cross-references in the resultant `node_modules/`; the only reference in this version is the reference to `sync-server` package itself (which means it's crucial that `packages/sync-server` directory structure is kept, which https://github.com/NixOS/nixpkgs/pull/386354 does).

In the future updates, we'll have to watch out the resulting `node_modules/` for additional cross-references.
