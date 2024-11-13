From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "stdenv: set NIX_DONT_SET_RPATH_FOR_TARGET on Darwin"
Date: Wed, 13 Nov 2024 13:20:39 +0000
Message-ID: <355667.c2473604218@nixpkgs.nixlore.dev>
In-Reply-To: <355667@nixpkgs.nixlore.dev>
References: <355667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355667#issuecomment-2473604218
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically this is breaking because it changes the semantics of Darwin as a target platform, but not reverting on 24.11 would keep this major regression for cross-compilation on stable until 25.05.

@RossComputerGuy Thoughts?
