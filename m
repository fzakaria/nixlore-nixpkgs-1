From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate packages to pkgs/by-name, take 1
Date: Fri, 08 Nov 2024 18:22:14 +0000
Message-ID: <354531.c2465484904@nixpkgs.nixlore.dev>
In-Reply-To: <354531@nixpkgs.nixlore.dev>
References: <354531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354531#issuecomment-2465484904
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Todo:

- [x] Check whether `passthru.updateScript` has a path instead of checking files having "update" in the name
- [x] Try evaluating files moved to `pkgs/by-name` (probably by nix repl stdin/stdout pipe again)
