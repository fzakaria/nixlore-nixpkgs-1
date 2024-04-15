From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] memos: 0.13.2 -> 0.21.0
Date: Mon, 15 Apr 2024 12:47:57 +0000
Message-ID: <304264.c2056774118@nixpkgs.nixlore.dev>
In-Reply-To: <304264@nixpkgs.nixlore.dev>
References: <304264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304264#issuecomment-2056774118
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinging maintainers: @5aaee9 who added the package. Whenever I try to build the package it seems to fail with error. 

```
memos-web> npm ERR! code 1
memos-web> npm ERR! path /build/web
memos-web> npm ERR! command failed
memos-web> npm ERR! command sh -c cd ../proto && buf generate
memos-web> npm ERR! sh: line 1: cd: ../proto: No such file or directory
memos-web> 
memos-web> npm ERR! Log files were not written due to an error writing to the directory: /nix/store/mpwbrmbc2hhvi7d37va614c0ik4gjq0m-memos-web-0.21.0-npm-deps/_logs
memos-web> npm ERR! You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
```

Any help would be appreciated
