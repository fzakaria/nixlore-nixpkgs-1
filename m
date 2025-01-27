From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Mon, 27 Jan 2025 16:34:50 +0000
Message-ID: <282798.c2616305924@nixpkgs.nixlore.dev>
In-Reply-To: <282798@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#issuecomment-2616305924
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The registry-based stuff is `registry-{hash}` with `cargo-vendor --no-merged-sources`.
The following URL is a working example:
https://gist.github.com/junjihashimoto/b9fa01ba5983e98a1e21322eca541752#file-cargo-config-toml-L103

In this PR, the path is `registry` not `registry-{hash}`, but it doesn't seem to matter whether the base registry has a hash or not.
