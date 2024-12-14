From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: git rev parsing for .version-suffix prints unwanted errors
Date: Sat, 14 Dec 2024 17:59:58 +0000
Message-ID: <365222.c2543213074@nixpkgs.nixlore.dev>
In-Reply-To: <365222@nixpkgs.nixlore.dev>
References: <365222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365222#issuecomment-2543213074
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of checking if the `.git` directory exists, I will probably just capture stderr that will avoid the error being shown.
