From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: add ifc support
Date: Wed, 16 Jul 2025 10:03:05 +0000
Message-ID: <330190.c3077853130@nixpkgs.nixlore.dev>
In-Reply-To: <330190@nixpkgs.nixlore.dev>
References: <330190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330190#issuecomment-3077853130
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I propose making it unconditional: https://github.com/NixOS/nixpkgs/pull/422675

@LordGrimmauld last time I checked upstream, it was optional (but indeed required as soon as you want to use BIM features), and I kept it optional just for the sake of keeping things as light as possible.

That being said, I'm only using freecad for opening ifc files so I'm all for enable it by default, thanks for having done that!
