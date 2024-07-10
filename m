From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove .envrc
Date: Wed, 10 Jul 2024 20:30:47 +0000
Message-ID: <325793.c2221388444@nixpkgs.nixlore.dev>
In-Reply-To: <325793@nixpkgs.nixlore.dev>
References: <325793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325793#issuecomment-2221388444
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the explanation of your use case, indeed I don't think any workaround is fit for this, so again I suggest you add support for a `.envrc.local`, I'd be okay with that.

> And to what benefit? So users don’t have to run nix-shell or have to set up their own, untracked .envrc that they do just once. This doesn’t seem like a value add.

The value comes from users _automatically_ being informed about the shell existing. Without that, most users wouldn't even be aware of it. It also comes with editor integration for a very smooth auto-formatting experience.

And note that even just in public GitHub repos, [over 14k of them](https://github.com/search?q=path%3A%2F%5C.envrc%24%2F&type=code) commit their `.envrc`, so it's not uncommon ;)
