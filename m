From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npm-check-updates: 16.14.12 -> 17.1.11
Date: Fri, 11 Oct 2024 11:37:48 +0000
Message-ID: <346891.c2407228312@nixpkgs.nixlore.dev>
In-Reply-To: <346891@nixpkgs.nixlore.dev>
References: <346891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346891#issuecomment-2407228312
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
$ ncu --packageFile ~/Workspace/my-app/package.json 
Using pnpm
Checking /home/honnip/Workspace/my-app/package.json
[====================] 12/12 100%

 @sveltejs/kit   ^2.6.3  →   ^2.6.4
 mdsvex         ^0.11.2  →  ^0.12.3
 svelte-check    ^3.8.6  →   ^4.0.4

Run ncu --packageFile /home/honnip/Workspace/my-app/package.json -u to upgrade /home/honnip/Workspace/my-app/package.json
```
Result of `nixpkgs-review pr 346891` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- npm-check-updates
