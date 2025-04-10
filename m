From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter-parsers.ocamllex: fix build on darwin
Date: Thu, 10 Apr 2025 13:37:28 +0000
Message-ID: <397010.c2793108173@nixpkgs.nixlore.dev>
In-Reply-To: <397010@nixpkgs.nixlore.dev>
References: <397010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397010#issuecomment-2793108173
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, making the FOD the same on all platforms is good and ensures compatibility with case‐sensitive APFS (and case‐insensitive Linux filesystems too, I suppose). Though you probably don't want to totally get rid of that code if it matters, just make sure there’s not clashes.

I’m not sure what you mean about having to set a hash. I probably don’t understand the Vim plugin infrastructure enough to see the issue.
