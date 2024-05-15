From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: fix build
Date: Wed, 15 May 2024 03:22:22 +0000
Message-ID: <311819.c2111508045@nixpkgs.nixlore.dev>
In-Reply-To: <311819@nixpkgs.nixlore.dev>
References: <311819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311819#issuecomment-2111508045
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where exactly was the build failure? I can't reproduce locally on `master` (8dee8bf3fd491cca2e6b541e17cd8bed4894dda6) nor on `staging` with
`nix build --impure --rebuild --expr 'with (import ./. {}); wayland.override { withDocumentation = true; }'`, it builds just fine on `x86_64-linux`
