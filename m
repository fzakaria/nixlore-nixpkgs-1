From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nerdfonts
Date: Sun, 11 Feb 2024 16:56:33 +0000
Message-ID: <288074.c1937808020@nixpkgs.nixlore.dev>
In-Reply-To: <288074@nixpkgs.nixlore.dev>
References: <288074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288074#issuecomment-1937808020
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please specify a Nixpkgs commit hash on which the issue is reproducible with the command:

```
nix build -Lf. nerdfonts
```

The build didn't fail for me on b6d10991241f2163fee7e60883689fcadcbc7ffa .
