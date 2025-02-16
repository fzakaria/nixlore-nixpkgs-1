From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] incus.ui: 0.7 -> incus-0.14.6, rename to incus-ui-canonical
Date: Sun, 16 Feb 2025 13:09:17 +0000
Message-ID: <382440.c2661425258@nixpkgs.nixlore.dev>
In-Reply-To: <382440@nixpkgs.nixlore.dev>
References: <382440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382440#issuecomment-2661425258
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but if I’m remembering correctly this package doesn’t have a top-level attribute.

Ah, it's only a passthru on `incus`. Yes, that explains it.

> Should probably consider moving it to a standalone package since it doesn’t depend on incus.

Makes sense, to also not fool CI with the number of rebuilds.
