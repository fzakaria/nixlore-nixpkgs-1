From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS test framework: add overriding methods
Date: Mon, 07 Jul 2025 17:24:26 +0000
Message-ID: <421480.c3045996615@nixpkgs.nixlore.dev>
In-Reply-To: <421480@nixpkgs.nixlore.dev>
References: <421480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421480#issuecomment-3045996615
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. This seems to happen, because `discoverTests` tries to *call* that function. This will affect all "old style" (handleTest / handleTestOn etc.) tests.
