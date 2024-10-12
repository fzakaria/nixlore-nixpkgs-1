From: "Lewenhaupt" <Lewenhaupt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh-abbr does not include completions
Date: Sat, 12 Oct 2024 17:04:22 +0000
Message-ID: <348110.c2408628291@nixpkgs.nixlore.dev>
In-Reply-To: <348110@nixpkgs.nixlore.dev>
References: <348110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348110#issuecomment-2408628291
X-GitHub-Login: Lewenhaupt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm installing it via the zsh home-manager module so
```
programs.zsh = {
  zsh-abbr = {
    enable = true;
  };
};
```
abbr list works as expected but I have no completions for the abbreviations.
In zsh-abbr they add the completions directory for fpath using `fpath+=${0:A:h}/completions` but I can't find that in the store (which I suspect is because the zsh-abbr package does not install it).
