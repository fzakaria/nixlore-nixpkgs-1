From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: inherit lua & node packages before overrides
Date: Mon, 17 Mar 2025 21:28:31 +0000
Message-ID: <390702.c2730971136@nixpkgs.nixlore.dev>
In-Reply-To: <390702@nixpkgs.nixlore.dev>
References: <390702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390702#issuecomment-2730971136
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> # NOTE: this overrides a luaPackages-based plugin

These comments look liked debug comments.  Maybe because the plugin definition have been moved to another file while before you could have jsut searched them within the file.

The PR changes the infra enough that this could have waited for more feedback rather than a blitzmerge. Some bikeshedding for instance. Like `extras.nix` is not very descriptive.
