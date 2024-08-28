From: "Tiecoon" <Tiecoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Kitty
Date: Wed, 28 Aug 2024 19:19:31 +0000
Message-ID: <337987.c2316085424@nixpkgs.nixlore.dev>
In-Reply-To: <337987@nixpkgs.nixlore.dev>
References: <337987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337987#issuecomment-2316085424
X-GitHub-Login: Tiecoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/336332/files is the merge that broke this, it does try to add nerd font symbols, I suspect its a font name mismatch as I have the nerd font symbols but without the all caps NERD. I have not confirmed this yet.
