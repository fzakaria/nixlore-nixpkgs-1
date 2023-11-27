From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typst-preview: 0.9.1 -> 0.9.2
Date: Mon, 27 Nov 2023 11:35:04 +0000
Message-ID: <270401.c1827659905@nixpkgs.nixlore.dev>
In-Reply-To: <270401@nixpkgs.nixlore.dev>
References: <270401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270401#issuecomment-1827659905
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@berberman @figsoda : Can you tell me if doing what I did for the Rust based derivation is OK ?

Basically, I removed the local `Cargo.lock` and `package.json` files and used the one from the Git repo.
