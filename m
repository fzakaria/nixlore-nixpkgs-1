From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmp: Portability improvements
Date: Sun, 09 Feb 2025 05:39:09 +0000
Message-ID: <380299.c2646079839@nixpkgs.nixlore.dev>
In-Reply-To: <380299@nixpkgs.nixlore.dev>
References: <380299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380299#issuecomment-2646079839
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suppose it should be conditional, if `ompdGdbSupport = false` + `strictDeps = true` (or cross) builds successfully. Unfortunately I can only test that properly in a few weeks.

Cross and non-cross both built with `strictDeps = true` and without Python in my testing.
