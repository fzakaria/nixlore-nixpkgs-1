From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: fix advanced-git-search-nvim override
Date: Thu, 05 Sep 2024 10:24:25 +0000
Message-ID: <339742.c2331163439@nixpkgs.nixlore.dev>
In-Reply-To: <339742@nixpkgs.nixlore.dev>
References: <339742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339742#issuecomment-2331163439
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto I think we'll need to remove; this is a telescope extension, and therefore loaded like this:
```lua
require("telescope").load_extension("advanced_git_search")
```
and I didn't find an easy way to trigger this with *Check statements, nor similar pattern for other loadable/oot telescope extensions; please, let me know if this is fine
