From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgmodeler: add darwin build
Date: Fri, 05 Apr 2024 07:52:05 +0000
Message-ID: <301513.c2039177558@nixpkgs.nixlore.dev>
In-Reply-To: <301513@nixpkgs.nixlore.dev>
References: <301513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301513#issuecomment-2039177558
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thats interesting. I don't have access to a `x86_64-darwin` builder and my own `aarch64-darwin` builder had no problems using `pkg-config` to find that lib..
I added the library and we'll see what hydra says

EDIT: So, this works on my `aarch64-darwin` and (by using rosetta 2 and extra-platforms) also as `x86_64-darwin` 😀
