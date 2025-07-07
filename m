From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Mon, 07 Jul 2025 14:01:24 +0000
Message-ID: <411958.c3045321886@nixpkgs.nixlore.dev>
In-Reply-To: <411958@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#issuecomment-3045321886
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can just as well do `postgresql.override { ... }` - you don't need a version specific attribute. Is there anything that I am missing?
