From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] foundationdb: pin Boost 1.86 and fix Makefile
Date: Fri, 24 Jan 2025 08:47:37 +0000
Message-ID: <376230.c2611980924@nixpkgs.nixlore.dev>
In-Reply-To: <376230@nixpkgs.nixlore.dev>
References: <376230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376230#issuecomment-2611980924
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please add `meta.broken = stdenv.buildPlatform != stdenv.hostPlatform`

Done
