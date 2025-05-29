From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] printrun: add missing platformdirs dependency
Date: Thu, 29 May 2025 16:56:44 +0000
Message-ID: <411882.c2920006600@nixpkgs.nixlore.dev>
In-Reply-To: <411882@nixpkgs.nixlore.dev>
References: <411882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411882#issuecomment-2920006600
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also reasonably sure we could remove the `platforms = platforms.linux`, but I can't test darwin.

pyglet doesn't support Darwin: https://github.com/NixOS/nixpkgs/issues/368061
But feel free to remove `meta.platforms` anyway, so printrun builds whenever pyglet is fixed.
