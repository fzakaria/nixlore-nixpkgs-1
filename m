From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter-parsers.ocamllex: fix build on darwin
Date: Thu, 10 Apr 2025 13:39:56 +0000
Message-ID: <397010.c2793132815@nixpkgs.nixlore.dev>
In-Reply-To: <397010@nixpkgs.nixlore.dev>
References: <397010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397010#issuecomment-2793132815
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m not sure what you mean about having to set a hash. I probably don’t understand the Vim plugin infrastructure enough to see the issue.

The updater would fetch an outdated hash, and we would still need to set the hash manually in overrides on each update. So this is not that different from what we have now
