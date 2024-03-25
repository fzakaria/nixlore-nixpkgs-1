From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib: use explicit name imports in `lib/systems`
Date: Mon, 25 Mar 2024 19:44:16 +0000
Message-ID: <295374.c2018778790@nixpkgs.nixlore.dev>
In-Reply-To: <295374@nixpkgs.nixlore.dev>
References: <295374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295374#issuecomment-2018778790
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a quibble (PR is fine), but most of it doesn't seems to be getting rid of `with`? I think explicit `lib.<name>` is fine? Sometimes "qualified name" style like that is easier to read because you don't need to remember what comes from where: "oh, it is calling some `lib` function" is immediately obvious.
