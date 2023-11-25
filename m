From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toVimPlugin: include neovim dependency only when necessary
Date: Sat, 25 Nov 2023 21:03:51 +0000
Message-ID: <269752.c1826419441@nixpkgs.nixlore.dev>
In-Reply-To: <269752@nixpkgs.nixlore.dev>
References: <269752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269752#issuecomment-1826419441
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually it doesn't change the number of rebuilds because the doc generation requires neovim too. Targeted staging then
