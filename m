From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtile: package option ignored
Date: Wed, 12 Feb 2025 21:58:05 +0000
Message-ID: <380376.c2654931921@nixpkgs.nixlore.dev>
In-Reply-To: <380376@nixpkgs.nixlore.dev>
References: <380376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380376#issuecomment-2654931921
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is probably a bug too. But I am not sure about that

Well it's just an alias, then please change it to qtile instead.
```
pkgs/top-level/aliases.nix
1189:  qtile-unwrapped = python3.pkgs.qtile; # Added 2023-05-12
```
