From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _1fps: init at 0.1.10
Date: Sun, 08 Sep 2024 02:59:23 +0000
Message-ID: <333281.r2288441156@nixpkgs.nixlore.dev>
In-Reply-To: <333281@nixpkgs.nixlore.dev>
References: <333281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333281#pullrequestreview-2288441156
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package name should be `_1fps` due to a limit of nix language:

```
nix-repl> 1a = 2
error: syntax error, unexpected '=', expecting end of file
       at «string»:1:4:
            1| 1a = 2
             |    ^

nix-repl> _1a = 2
```

Also by-name path and commit message.
