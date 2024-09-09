From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: drop gnome2.GConf dependency
Date: Mon, 09 Sep 2024 03:03:07 +0000
Message-ID: <340633.c2337019600@nixpkgs.nixlore.dev>
In-Reply-To: <340633@nixpkgs.nixlore.dev>
References: <340633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340633#issuecomment-2337019600
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to build gconf without orbit?

Otherwise, I don't see why we shouldn't just pin gcc for orbit instead. Sure, that kicks down the bucket for a few years but I'm not aware of any compat issues here. This is common practice. If there were compat issues between binaries built by different compilers, that'd be a bug in the compiler(s).
