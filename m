From: "emilyalbini" <emilyalbini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: fails checkhealth because 'modifiable' is off
Date: Sat, 29 Mar 2025 12:17:14 +0000
Message-ID: <394243.c2763338106@nixpkgs.nixlore.dev>
In-Reply-To: <394243@nixpkgs.nixlore.dev>
References: <394243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394243#issuecomment-2763338106
X-GitHub-Login: emilyalbini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also saw this, it seems to be caused by nvim-lspconfig: https://github.com/neovim/nvim-lspconfig/issues/3664
