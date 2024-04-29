From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-wide: Replace unsupported dontCheck with doCheck attribute
Date: Mon, 29 Apr 2024 21:27:20 +0000
Message-ID: <307838.c2083706645@nixpkgs.nixlore.dev>
In-Reply-To: <307838@nixpkgs.nixlore.dev>
References: <307838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307838#issuecomment-2083706645
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my mind only the `doPhase` should be supported, in order to avoid (more) confusion.

But, in the name of backwards compatibility, your idea of "negating alias" is good.
