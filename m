From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: John - ssh2john: AttributeError: module 'base64' has no attribute 'decodestring'
Date: Fri, 17 Nov 2023 15:11:16 +0000
Message-ID: <267978.c1816602951@nixpkgs.nixlore.dev>
In-Reply-To: <267978@nixpkgs.nixlore.dev>
References: <267978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267978#issuecomment-1816602951
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime, I believe you should be able to work around this by overriding the python version locally:

```shell
nix-shell -p 'john.override { python3Packages = python38Packages; }'
```
