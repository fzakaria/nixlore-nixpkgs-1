From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta: Improve performance
Date: Tue, 14 Nov 2023 13:50:09 +0000
Message-ID: <267309.c1810239799@nixpkgs.nixlore.dev>
In-Reply-To: <267309@nixpkgs.nixlore.dev>
References: <267309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267309#issuecomment-1810239799
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Couldn't (and shouldn't) the `inherit` thing` be done as an optimization in the interpreter? That way all Nix files would benefit from it.

Yes but I'm not that familiar with the nix codebase.

There was some discussion in https://github.com/NixOS/nixpkgs/pull/266886
