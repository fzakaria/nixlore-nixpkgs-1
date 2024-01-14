From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-render-docs: cannot render commonmark
Date: Sun, 14 Jan 2024 21:22:11 +0000
Message-ID: <280514.c1891075879@nixpkgs.nixlore.dev>
In-Reply-To: <280514@nixpkgs.nixlore.dev>
References: <280514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280514#issuecomment-1891075879
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pennae what do you mean by `tag`? 

I found this (not sure if it is the right file)  
https://github.com/NixOS/nixpkgs/blob/3763c9f08f7838b80bf9726782ec84a8e9f27d33/doc/functions.md?plain=1#L5

Would that become something like that?

````md
# Functions reference {#chap-functions}

The nixpkgs repository has several utility functions to manipulate Nix expressions.

```{=include=} sections auto-id-prefix="sec-functions"
functions/library.md
functions/generators.section.md
functions/debug.section.md
functions/prefer-remote-fetch.section.md
functions/nix-gitignore.section.md
```

`````

Could you point me to the right file where the id generation would happen?
