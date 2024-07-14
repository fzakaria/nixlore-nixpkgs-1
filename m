From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Cargo.lock` considered harmful
Date: Sun, 14 Jul 2024 18:15:20 +0000
Message-ID: <327063.c2227438352@nixpkgs.nixlore.dev>
In-Reply-To: <327063@nixpkgs.nixlore.dev>
References: <327063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327063#issuecomment-2227438352
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've talked with enough upstreams to be fully convinced that they will *intentionally* make the wrong choice about `Cargo.lock`. In particular, many of them think of a false "library" vs "binary" dichotomy based on poor advice that [used to be enshrined in Cargo's FAQ](https://stackoverflow.com/a/63967863/264985), and while the live FAQ no longer has this exact wording, it's still a very popular meme among Rust crate authors. We can't just think of ourselves and hope that upstreams will come around to our way of thinking.
