From: "fleimgruber" <fleimgruber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NeoVim: LazyVim plugin in :checkhealth, but not loaded
Date: Sun, 09 Jun 2024 12:50:29 +0000
Message-ID: <316733.c2156535842@nixpkgs.nixlore.dev>
In-Reply-To: <316733@nixpkgs.nixlore.dev>
References: <316733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316733#issuecomment-2156535842
X-GitHub-Login: fleimgruber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIUC, then `programs.neovim.runtime.lua.source` would be set to the `lazy.lua` config file. What's the difference compared to the customRC + runtimepath approach?
