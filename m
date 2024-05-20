From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvimpager
Date: Mon, 20 May 2024 18:40:47 +0000
Message-ID: <313134.c2121000107@nixpkgs.nixlore.dev>
In-Reply-To: <313134@nixpkgs.nixlore.dev>
References: <313134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313134#issuecomment-2121000107
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To my knowledge the actual functionality of nvimpager is not affected but the default colorscheme in neovim changed and my test depend on it. So a quickfix might be `doCheck=false;` if that is acceptable.
