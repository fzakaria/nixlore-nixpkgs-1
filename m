From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.textual: refactor
Date: Fri, 26 Jul 2024 19:31:21 +0000
Message-ID: <296248.c2253347790@nixpkgs.nixlore.dev>
In-Reply-To: <296248@nixpkgs.nixlore.dev>
References: <296248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296248#issuecomment-2253347790
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like it broke a dependency chain with treesitter-languages being limited to python 3.11 because of using `tree-sitter0_21`.
