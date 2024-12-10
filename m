From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos-rebuild-ng: add module changes and port tests from nixos-rebuild
Date: Tue, 10 Dec 2024 18:15:05 +0000
Message-ID: <363922.c2532516647@nixpkgs.nixlore.dev>
In-Reply-To: <363922@nixpkgs.nixlore.dev>
References: <363922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363922#issuecomment-2532516647
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From the changes it looks like this is already fixed, just posting here to confirm that's indeed the case :)
>
> When I run `nixos-rebuild-ng repl --flake .#<hostname>` (with a relative path to the flake) I'm getting this error:
>
> ```
>        error: flake reference '.' is not an absolute path
> ```
Yes, it should be fixed.
