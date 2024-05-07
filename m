From: "ahirner" <ahirner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] edgedb: 4.1.1 -> 5.1.0
Date: Tue, 07 May 2024 15:40:49 +0000
Message-ID: <309768.c2098760032@nixpkgs.nixlore.dev>
In-Reply-To: <309768@nixpkgs.nixlore.dev>
References: <309768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309768#issuecomment-2098760032
X-GitHub-Login: ahirner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Format with nixfmt

Thx!
Builds and works for `x86_64-darwin`.

> currently all branches are in

I observed that `5.1.0` does provide hints in a sane way, e.g. before changing `dbschema/migration` formats:

![image](https://github.com/NixOS/nixpkgs/assets/6055037/3c46d38a-cf24-44a3-ae58-0a01d19d7a1d)

Anyway, I support to not backport and add a release note for 24.05.

This would still go to unstable, or is there another staging mechanism @kirillrdy ? Pardon if that should be obvious from `Contributing.md`.
