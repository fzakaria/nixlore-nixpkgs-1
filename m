From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS test framework: add overriding methods
Date: Mon, 07 Jul 2025 16:40:24 +0000
Message-ID: <421480.c3045875775@nixpkgs.nixlore.dev>
In-Reply-To: <421480@nixpkgs.nixlore.dev>
References: <421480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421480#issuecomment-3045875775
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. `.extend` is a function, but is not expected to be "called" via command line like this. `bind.tests.kubernetes-dns-multi-node` is a derivation right? Why do you recurse into its attributes / where does that happen?
