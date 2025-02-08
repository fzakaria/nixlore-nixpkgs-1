From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmp: Portability improvements
Date: Sat, 08 Feb 2025 12:56:52 +0000
Message-ID: <380299.c2645492202@nixpkgs.nixlore.dev>
In-Reply-To: <380299@nixpkgs.nixlore.dev>
References: <380299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380299#issuecomment-2645492202
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose it should be conditional, if `ompdGdbSupport = false` + `strictDeps = true` (or cross) builds successfully. Unfortunately I can only test that properly in a few weeks.
