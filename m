From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] satyrographosInstallHook: init
Date: Thu, 13 Feb 2025 04:15:57 +0000
Message-ID: <372555.c2655436933@nixpkgs.nixlore.dev>
In-Reply-To: <372555@nixpkgs.nixlore.dev>
References: <372555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372555#issuecomment-2655436933
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the mentions, I was researching afterwards and found [the statement](https://github.com/gfngfn/SATySFi/blob/c2cbc482bce2b7a2b326e037158c33250a7e2043/CHANGELOG.md?plain=1#L125). It seems that if you place the library in the project root, the compiler will recognize it. I would like to solve this problem by providing a tool at the same time that can be run on `shellHook`.
