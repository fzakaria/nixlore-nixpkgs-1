From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postfix: add slow domain
Date: Wed, 09 Apr 2025 09:12:28 +0000
Message-ID: <381789.c2788922303@nixpkgs.nixlore.dev>
In-Reply-To: <381789@nixpkgs.nixlore.dev>
References: <381789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381789#issuecomment-2788922303
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like all of this could be set before using existing options — why do we need new ones?

I know, but basically, "slow domains" is an abstraction that facilitates a common per-domain rate-limiting configuration in Postfix.
And to go even further, this is already a widespread use in several professional settings.
I don't see any problem with adding this feature, especially considering the benefits it brings.
