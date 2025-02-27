From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pingvin-share-backend: incompatible prisma-engines
Date: Thu, 27 Feb 2025 17:31:29 +0000
Message-ID: <385601.c2688642144@nixpkgs.nixlore.dev>
In-Reply-To: <385601@nixpkgs.nixlore.dev>
References: <385601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385601#issuecomment-2688642144
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Error { status: InvalidArg, reason: "missing field `enableTracing`", maybe_raw: 0x0 }

The `enableTracing` flag was added in https://github.com/prisma/prisma/commit/aa35416c592f9fa521761a157ef8f4b62d3ebe15
