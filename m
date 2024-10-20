From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System path fails to build when switching to a configuration
Date: Sun, 20 Oct 2024 13:37:56 +0000
Message-ID: <349816.c2424966156@nixpkgs.nixlore.dev>
In-Reply-To: <349816@nixpkgs.nixlore.dev>
References: <349816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349816#issuecomment-2424966156
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debug by adding 

`set -x`
`set +x`
Above and below those lines

For example by replacing the module https://wiki.nixos.org/wiki/Nixpkgs/Reviewing_changes#Modules (does not have to use fetchers, can use local paths)
