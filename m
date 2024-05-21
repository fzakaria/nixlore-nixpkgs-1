From: "arevno" <arevno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LunarVim: `nvim-treesitter` error
Date: Tue, 21 May 2024 15:44:38 +0000
Message-ID: <312971.c2122922774@nixpkgs.nixlore.dev>
In-Reply-To: <312971@nixpkgs.nixlore.dev>
References: <312971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312971#issuecomment-2122922774
X-GitHub-Login: arevno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following up, the issue appears to be in neovim-0.10.0-1 (at least on Arch, I assume the same for Nix?). After downgrading to neovim-0.9.5-6, everything works fine again.
