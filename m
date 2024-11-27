From: "emilBeBri" <emilBeBri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `quarto` cannot `render`
Date: Wed, 27 Nov 2024 12:47:51 +0000
Message-ID: <349444.c2503793920@nixpkgs.nixlore.dev>
In-Reply-To: <349444@nixpkgs.nixlore.dev>
References: <349444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349444#issuecomment-2503793920
X-GitHub-Login: emilBeBri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same error on arch linux  .

quarto 1.4.533.r4.g2da03b4b5
deno 2.0.1 (stable, release, x86_64-unknown-linux-gnu)
v8 12.9.202.13-rusty
typescript 5.6.2

Been using quarto for 3 years and I don't have any other tool which so frequently breaks, because of deno :(


usig the bin-pre-release works though:
yay -S --sudoflags '-A' quarto-cli-bin-pre-release
