From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim treesitter plugin conflicts with bundled treesitter grammer
Date: Mon, 25 Mar 2024 13:37:01 +0000
Message-ID: <282927.c2018025876@nixpkgs.nixlore.dev>
In-Reply-To: <282927@nixpkgs.nixlore.dev>
References: <282927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282927#issuecomment-2018025876
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you additionally install the respective parser with the `nvim-treesitter.withPlugins` function, it will find the additional parser (which seems to be compatible) before the bundled one.

This is my workaround as well.
