From: "5aaee9" <5aaee9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] memos: 0.13.2 -> 0.21.0
Date: Tue, 16 Apr 2024 03:17:55 +0000
Message-ID: <304264.c2058156750@nixpkgs.nixlore.dev>
In-Reply-To: <304264@nixpkgs.nixlore.dev>
References: <304264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304264#issuecomment-2058156750
X-GitHub-Login: 5aaee9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fixed the issue, but now buf is not working
> 
> ```
>        > npm ERR! command sh -c cd ../proto && buf generate
>        > npm ERR! Failure: the server hosted at that remote is unavailable.
> ```
> 
> could it be because buf can't access network in the environment?

buf generate cant access the net in sandbox, you can try to use FOD to get the output

Ref: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/zi/zitadel/package.nix#L53-L82
