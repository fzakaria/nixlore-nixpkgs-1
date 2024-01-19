From: "slotThe" <slotThe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.lsp-mode: Add option to compile with plist support
Date: Fri, 19 Jan 2024 07:12:22 +0000
Message-ID: <281707.c1899883734@nixpkgs.nixlore.dev>
In-Reply-To: <281707@nixpkgs.nixlore.dev>
References: <281707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281707#issuecomment-1899883734
X-GitHub-Login: slotThe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was actually not aware that `lsp-mode.overrideAttrs old: { LSP_USE_PLISTS = true; }` worked (is this documented somewhere?). I still personally think that having an actual option would be better for users, but if you feel like the implementation it too complex to justify this then feel free to close.
