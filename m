From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlauncher: refactor
Date: Thu, 16 May 2024 18:10:05 +0000
Message-ID: <286380.c2115894906@nixpkgs.nixlore.dev>
In-Reply-To: <286380@nixpkgs.nixlore.dev>
References: <286380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286380#issuecomment-2115894906
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The [docs for lists](https://nixos.org/guides/nix-pills/04-basics-of-language.html#lists) doesn't have anything about accessing a specific index in a list either.

Try `builtins.elemAt`
