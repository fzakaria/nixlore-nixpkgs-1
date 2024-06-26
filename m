From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.28 -> 0.4.32
Date: Wed, 26 Jun 2024 19:30:46 +0000
Message-ID: <318995.c2192481787@nixpkgs.nixlore.dev>
In-Reply-To: <318995@nixpkgs.nixlore.dev>
References: <318995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318995#issuecomment-2192481787
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, it crashes in a different way:

It looks like it has just run out of disk space, eg `write (No space left on device)`
