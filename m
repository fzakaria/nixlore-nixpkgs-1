From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/outline: add discord auth
Date: Mon, 14 Jul 2025 15:36:16 +0000
Message-ID: <422943.c3070045822@nixpkgs.nixlore.dev>
In-Reply-To: <422943@nixpkgs.nixlore.dev>
References: <422943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422943#issuecomment-3070045822
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it is only visible in the github UI, not in the terminal.

You just haven't `git fetch`ed, because those merges do exist:
```console
$ gog1 master..
* 7f453d0772b6 (HEAD) nixos/outline: Add defaults for discord auth SERVER_ID and SERVER_ROLES
*   7e8ebeaffae0 Merge branch 'feat/outline-discord-auth' of github.com:MiaFoxcat/nixpkgs into feat/outline-discord-auth
|\
| * 8e30da1f9611 nixos/outline: Change discord auth serverRoles type
|/
* b315a3402232 nixos/outline: add discord auth
```
(`gog1` is my alias for `git log --outline --graph --decorate`, without `--all`)
