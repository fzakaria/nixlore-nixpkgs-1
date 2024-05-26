From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: vendor subprojects locally
Date: Sun, 26 May 2024 09:38:11 +0000
Message-ID: <314270.c2132153894@nixpkgs.nixlore.dev>
In-Reply-To: <314270@nixpkgs.nixlore.dev>
References: <314270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314270#issuecomment-2132153894
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't need to have QEMU build its own dtc — we just need to provide it as a build input: #314806.  Presumably that's why upstream doesn't include this in its tarball.  I think it's mostly there as a development aid.
