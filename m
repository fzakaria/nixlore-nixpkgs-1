From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonnet: Fix build failures on Darwin
Date: Fri, 09 Feb 2024 00:36:07 +0000
Message-ID: <286572.c1935148222@nixpkgs.nixlore.dev>
In-Reply-To: <286572@nixpkgs.nixlore.dev>
References: <286572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286572#issuecomment-1935148222
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could probably set `nokogiri` cflags using `gemConfig` like so: 

https://github.com/NixOS/nixpkgs/blob/8f7fe95a8d428e908d1e8fd6263bd2df1b6cd07c/pkgs/applications/networking/misc/zammad/default.nix#L76-L94
