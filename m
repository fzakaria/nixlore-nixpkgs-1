From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Thu, 25 Jul 2024 22:44:10 +0000
Message-ID: <314440.c2251521744@nixpkgs.nixlore.dev>
In-Reply-To: <314440@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#issuecomment-2251521744
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> could just have its own key. What do you think?

@dpc, you mean to add an alias to `settings.web.pinned.repositories`? what problem would it solve?
Note that [we previously reverted from type-checking `settings`](https://github.com/NixOS/nixpkgs/pull/314440#issuecomment-2145133671).
