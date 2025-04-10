From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter-parsers.ocamllex: fix build on darwin
Date: Thu, 10 Apr 2025 12:56:01 +0000
Message-ID: <397010.c2792675640@nixpkgs.nixlore.dev>
In-Reply-To: <397010@nixpkgs.nixlore.dev>
References: <397010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397010#issuecomment-2792675640
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will probably break the build on case‐sensitive APFS. `postFetch` clean‐ups are a better solution (I’m not sure what you mean by “`postFetch` does not affect `hash`”).

Ugh.. yeah, forgot about that..
