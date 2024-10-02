From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: edgedb
Date: Wed, 02 Oct 2024 00:52:50 +0000
Message-ID: <345806.c2387386210@nixpkgs.nixlore.dev>
In-Reply-To: <345806@nixpkgs.nixlore.dev>
References: <345806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345806#issuecomment-2387386210
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll close this issue because my fish completion gets hash collison (means my /nix/store not good)
```
string split: - hashes of green query instances: unknown option                                                                                   ✔  09:50:29

/nix/store/2skb5jg030bcv3jrb3qx4immb4c7piaa-fish-3.7.1/share/fish/completions/rustc.fish (line 1):
string split -m 1 ' ' $line
^
in command substitution
	called on line 43 of file /nix/store/2skb5jg030bcv3jrb3qx4immb4c7piaa-fish-3.7.1/share/fish/completions/rustc.fish
from sourcing file /nix/store/2skb5jg030bcv3jrb3qx4immb4c7piaa-fish-3.7.1/share/fish/completions/rustc.fish

(Type 'help string' for related documentation)
string split: - hash collisions of query keys: unknown option

/nix/store/2skb5jg030bcv3jrb3qx4immb4c7piaa-fish-3.7.1/share/fish/completions/rustc.fish (line 1):
string split -m 1 ' ' $line
^
in command substitution
	called on line 43 of file /nix/store/2skb5jg030bcv3jrb3qx4immb4c7piaa-fish-3.7.1/share/fish/completions/rustc.fish
from sourcing file /nix/store/2skb5jg030bcv3jrb3qx4immb4c7piaa-fish-3.7.1/share/fish/completions/rustc.fish

(Type 'help string' for related documentation)
```
I'll repair /nix/store and try again
