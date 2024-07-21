From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freej2me: init at 0-unstable-2024-02-16
Date: Sun, 21 Jul 2024 17:08:21 +0000
Message-ID: <326677.c2241715246@nixpkgs.nixlore.dev>
In-Reply-To: <326677@nixpkgs.nixlore.dev>
References: <326677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326677#issuecomment-2241715246
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The only thing that uses Freeimage is @hex007 's SDL interface, which like the Libretro core, is completely optional. -- @recompileorg ([hex007/freej2me#221 (comment)](https://github.com/hex007/freej2me/issues/221#issuecomment-2241247116))
> 
> @Sigmanificient How does this affect things in practice on NixOS?

Dropped the SDL front-end, which was optional anyway. java and libretro implementation are remaining so it is still interesting to have it around, has it still has the core part of the project.
