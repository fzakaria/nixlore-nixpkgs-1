From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: 0.20.8 -> 0.20.9
Date: Sat, 27 Jan 2024 10:47:06 +0000
Message-ID: <284045.c1913112460@nixpkgs.nixlore.dev>
In-Reply-To: <284045@nixpkgs.nixlore.dev>
References: <284045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284045#issuecomment-1913112460
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It triggers more rebuilds than the previous PR and while these are not the biggest plugins (rebuilds grammars, neovim which in turn triggers plugin rebuilds), if we are not in a hurry it's best to target staging I would say
