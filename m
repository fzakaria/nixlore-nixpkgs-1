From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/keycloak: keycloak should run as non-root
Date: Sun, 06 Jul 2025 14:18:29 +0000
Message-ID: <422823.c3041790528@nixpkgs.nixlore.dev>
In-Reply-To: <422823@nixpkgs.nixlore.dev>
References: <422823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422823#issuecomment-3041790528
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops, I saw that there wasn't a user defined anywhere, and I didn't know about `DynamicUser` (that's a pretty useful feature!). I've got a sandboxing use case that requires me to assign it a static user, so I'll still put together a PR that adds it as an option.
