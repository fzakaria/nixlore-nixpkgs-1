From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "cvc5: 1.1.1 -> 1.1.2"
Date: Sun, 17 Mar 2024 14:16:47 +0000
Message-ID: <296662.c2002487235@nixpkgs.nixlore.dev>
In-Reply-To: <296662@nixpkgs.nixlore.dev>
References: <296662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296662#issuecomment-2002487235
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@panda2134 Please test if the following command
```nix
nix build github:NixOS/nixpkgs/<rev>#cvc5
```
gives you

- A working `cvc5`, with `<rev>` replaced by `28bb472dcd7027da97bc59fdc1c4a4ebeffb8665`.
- A non-working `cvc5`, with `<rev>` replaced by `6e40f37fa37aee5b9aeb828b15cc360198d8b201`.

I'll undraft this PR if both conditions are met.
