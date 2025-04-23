From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace `rev` with `tag`
Date: Wed, 23 Apr 2025 22:11:34 +0000
Message-ID: <396749.c2825604515@nixpkgs.nixlore.dev>
In-Reply-To: <396749@nixpkgs.nixlore.dev>
References: <396749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396749#issuecomment-2825604515
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just saw this, but for future reference the script in https://github.com/NixOS/nixpkgs/pull/368177 can be adapted to perform this operation and verify each change with `nix-build ... --check`
