From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update gleam, use v0.32.2
Date: Fri, 10 Nov 2023 09:00:06 +0000
Message-ID: <265867.c1805339342@nixpkgs.nixlore.dev>
In-Reply-To: <265867@nixpkgs.nixlore.dev>
References: <265867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265867#issuecomment-1805339342
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tcoopman that is the right place.
The error says that there is a missing framework SystemConfiguration. If you search for this in nixpkgs, it should give you examples of how to add the dependency.
Basically you need to add it as a buildInput with lib.optional and stdenv.isdarwin.

I realise this might be a lot to digest and you might not have time for this. Im travelling until december, but happy to review any PRs until then.
