From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualbox: restore ability to build with Open Watcom (off by default)
Date: Fri, 01 Nov 2024 22:17:00 +0000
Message-ID: <352914.c2452662651@nixpkgs.nixlore.dev>
In-Reply-To: <352914@nixpkgs.nixlore.dev>
References: <352914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352914#issuecomment-2452662651
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well… yeah, but the compiler we’re using to build them is itself sourced from binaries, hence the package name, so I don’t think it’s really any better from a bootstrapping perspective :) Still, fine to have this if it’s useful.
