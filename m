From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.mini-*
Date: Thu, 22 Aug 2024 11:59:27 +0000
Message-ID: <331156.r2254294013@nixpkgs.nixlore.dev>
In-Reply-To: <331156@nixpkgs.nixlore.dev>
References: <331156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331156#pullrequestreview-2254294013
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM! I also manually verified there are all plugins from https://github.com/echasnovski?tab=repositories&q=mini&type=&language=&sort=name in `vim-plugin-names` and output of `nixpkgs-review`.

Though I have concerns about the maintainability of such an approach, we will forget about adding new plugins (if that arises) to this list. @teto, is this a problem, or could we merge this?

Reviewed-by: PerchunPak <PerchunPak@users.noreply.github.com>
