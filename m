From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-qmljs: init
Date: Thu, 18 Dec 2025 17:25:04 +0000
Message-ID: <420833.c3671323019@nixpkgs.nixlore.dev>
In-Reply-To: <420833@nixpkgs.nixlore.dev>
References: <420833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420833#issuecomment-3671323019
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jaredmontoya do you want to add yourself as a maintainer as per  https://github.com/NixOS/nixpkgs/issues/471795 ? i dont think it's huge work but ti's nice at least one person using the grammar . 

From a quick read of pkgs/development/tools/parsing/tree-sitter/grammars/./grammar-sources.nix , you would need to add a `meta.maintainers` field . @kimburgess (aka the tree-sitter king) can correct me if am wrong
