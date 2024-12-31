From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: Don't flood stdout when included in `mkShell`
Date: Tue, 31 Dec 2024 19:26:27 +0000
Message-ID: <369577.rc1900243093@nixpkgs.nixlore.dev>
In-Reply-To: <369577.patch.09388f4eb330@nixpkgs.nixlore.dev>
References: <369577@nixpkgs.nixlore.dev> <369577.patch.09388f4eb330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369577#discussion_r1900243093
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/utils.sh b/pkgs/development/interpreters/lua-5/utils.sh
> @@ -77,7 +77,7 @@ _addToLuaPath() {
>    # if [ -n "${pythonPathsSeen[$dir]}" ]; then return; fi
>    if [[ -n "${luaPathsSeen[$dir]:-}" ]]; then
>    # if [ -n "${luaPathsSeen[$dir]}" ]; then

could you remove this leftover as well please ?
