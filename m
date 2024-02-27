From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `typescript-language-server` broken?
Date: Tue, 27 Feb 2024 01:33:21 +0000
Message-ID: <291709.c1965631491@nixpkgs.nixlore.dev>
In-Reply-To: <291709@nixpkgs.nixlore.dev>
References: <291709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291709#issuecomment-1965631491
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I don't see `typescript-language-server` as a top-level package:

```console
~/C/nixpkgs on master 
❯ nix run -f . typescript-language-server -- --help
error: attribute 'typescript-language-server' in selection path 'typescript-language-server' not found
```

Do you mean `nodePackages.typescript-language-server`? If so, it seems to be working for me.
