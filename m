From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jumpy: 0.8.0 -> 0.12.2
Date: Sun, 29 Jun 2025 16:44:06 +0000
Message-ID: <377607.c3016850651@nixpkgs.nixlore.dev>
In-Reply-To: <377607@nixpkgs.nixlore.dev>
References: <377607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377607#issuecomment-3016850651
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have opened https://github.com/fishfolk/jumpy/pull/1051 that addresses the problem with the `rapier2d` dependency. It builds and runs successfully on `x86-64_linux` when I add it to `cargoPatches`.
