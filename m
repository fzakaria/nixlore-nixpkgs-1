From: "anuramat" <anuramat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: todo-txt-cli: bash completion not working
Date: Mon, 23 Dec 2024 12:56:03 +0000
Message-ID: <367635.c2559660585@nixpkgs.nixlore.dev>
In-Reply-To: <367635@nixpkgs.nixlore.dev>
References: <367635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367635#issuecomment-2559660585
X-GitHub-Login: anuramat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's caused by this line:
https://github.com/NixOS/nixpkgs/blob/d510f60a4de5c252c5fd28937ae79480681b66e6/pkgs/by-name/to/todo-txt-cli/package.nix#L22
changing the destination filename to `todo.sh` fixes the issue
