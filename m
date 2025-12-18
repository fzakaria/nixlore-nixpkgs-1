From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-qmljs: init
Date: Thu, 18 Dec 2025 13:43:53 +0000
Message-ID: <420833.r3593076943@nixpkgs.nixlore.dev>
In-Reply-To: <420833@nixpkgs.nixlore.dev>
References: <420833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420833#pullrequestreview-3593076943
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Declaration format is all spot on. Hopefully this was a bit simpler now :)

Very minor nitpick though: maintaining lexical ordering across these (e.g. insert above `query`) will make pendants like me much happier.
