From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixpkgs-manual.lib-docs (aarch64-darwin)
Date: Thu, 12 Sep 2024 18:37:11 +0000
Message-ID: <339808.c2346986317@nixpkgs.nixlore.dev>
In-Reply-To: <339808@nixpkgs.nixlore.dev>
References: <339808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339808#issuecomment-2346986317
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep: https://github.com/NixOS/nixpkgs/blob/a0bc9c076c6300a4ff44b8884d99db40b7693ab1/doc/doc-support/lib-function-docs.nix#L105-L109

I’m guessing you have the sandbox on, right? (edit: yep, you do.) I’m not sure why it’s looking at the store, but perhaps `--store $(mktemp -d)` would help.
