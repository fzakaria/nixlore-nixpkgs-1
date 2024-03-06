From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luarocks: 3.9.2 -> 3.10.0
Date: Wed, 06 Mar 2024 13:18:21 +0000
Message-ID: <293619.c1980857162@nixpkgs.nixlore.dev>
In-Reply-To: <293619@nixpkgs.nixlore.dev>
References: <293619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293619#issuecomment-1980857162
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for linking the changelog. It might fix a few issues the neovim community has reported along with the impossibility to parallelize the nixpkgs luarocks update script. Tested it on linux x86 with success. I will wait for CI a bit but let's merge afterwards.
