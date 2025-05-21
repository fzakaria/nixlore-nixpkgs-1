From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: fix `checkPhase` on sandboxed Darwin
Date: Wed, 21 May 2025 06:42:54 +0000
Message-ID: <398188.c2896782489@nixpkgs.nixlore.dev>
In-Reply-To: <398188@nixpkgs.nixlore.dev>
References: <398188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398188#issuecomment-2896782489
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice find! I missed the other PR. When I first ran into this issue I couldn't reproduce it after disabling the sandbox, but it must've been a coincidence.
