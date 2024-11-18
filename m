From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Mon, 18 Nov 2024 17:04:21 +0000
Message-ID: <354543.c2483614715@nixpkgs.nixlore.dev>
In-Reply-To: <354543@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#issuecomment-2483614715
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Personally I'd prefer Bash as the first choice, and Python as the 2nd, as I think Python's syntax is sane, but I agree that if you want to build a JSON file iteratively then Bash is a no-go.

The power of shell shines when ad-hoc file IO and pipeline are needed. Still Bash is both weak and obscure, even in the field of string manipulating. Python is good at everything that does not demand performance, yet it encourages a (mostly) imperative style of programming, which I just can't bear mixing with the functional Nix code, nor can I understand why it is so popular among Nixpkgs code base 😂

Although I don't appreciate its philosophy as a interactive shell and have given up using it for daily chores from a year ago, it is said that Nushell does excellently in this sort of jobs. It also gain some popularity in the community. If its unstability do not matter so much, I think it would be the best choice.
