From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tree-sitter: 0.25.4 -> 0.25.6, update grammars
Date: Thu, 10 Jul 2025 10:15:28 +0000
Message-ID: <414233.c3056755876@nixpkgs.nixlore.dev>
In-Reply-To: <414233@nixpkgs.nixlore.dev>
References: <414233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414233#issuecomment-3056755876
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's outdated and they haven't released an update yet: https://github.com/tree-sitter/py-tree-sitter/releases

So I guess that package should get `meta.broken = true;`... Or we could set it to an `unstable` version somewhere after [this PR](https://github.com/tree-sitter/py-tree-sitter/pull/333)
