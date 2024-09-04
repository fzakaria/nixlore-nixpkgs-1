From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust std missing because of broken libunwind
Date: Wed, 04 Sep 2024 17:41:12 +0000
Message-ID: <339578.c2329640145@nixpkgs.nixlore.dev>
In-Reply-To: <339578@nixpkgs.nixlore.dev>
References: <339578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339578#issuecomment-2329640145
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works on my machine. You sure you don't have disk corruption on wherever your nix store is located?

PS use `packages` not `buildInputs` in `mkShell`.
