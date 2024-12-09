From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVarsWith: init
Date: Mon, 09 Dec 2024 17:58:02 +0000
Message-ID: <360771.c2528926431@nixpkgs.nixlore.dev>
In-Reply-To: <360771@nixpkgs.nixlore.dev>
References: <360771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360771#issuecomment-2528926431
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The interface I expected for `replaceVarsWith` was an [adapted `stdenv.mkDerivation`](https://github.com/NixOS/nixpkgs/pull/234651), rather than a function of three arguments.

That works for me, too.

I'm not bound to the current interface at all - I'm all ears for alternative suggestions.
