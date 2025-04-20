From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.@prisma/language-server: drop
Date: Sun, 20 Apr 2025 13:56:23 +0000
Message-ID: <392481.c2817180794@nixpkgs.nixlore.dev>
In-Reply-To: <392481@nixpkgs.nixlore.dev>
References: <392481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392481#issuecomment-2817180794
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `getaddrinfo EAI_AGAIN registry.npmjs.org`
> 
> Maybe registry.npmjs.org was down at the time?

No, the sandbox isn't allowed to contact the internet.
