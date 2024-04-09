From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goxlr-utility: 1.0.0 -> 1.1.1
Date: Tue, 09 Apr 2024 17:53:10 +0000
Message-ID: <302884.c2045785267@nixpkgs.nixlore.dev>
In-Reply-To: <302884@nixpkgs.nixlore.dev>
References: <302884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302884#issuecomment-2045785267
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that's interesting. `nix-build -A goxlr-utility` in `nixpkgs` directory doesn't have that same limitation as https://gist.github.com/GrahamcOfBorg/c244301a7b50008be10af5d909f7a552 seems to have.

Hmm, I guess there's no need to use remote `Cargo.lock` though, we have the exact same file under `${src}`.
