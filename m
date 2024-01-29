From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] packagekit: 1.2.5.1pre -> 1.2.8
Date: Mon, 29 Jan 2024 21:28:43 +0000
Message-ID: <279253.c1915604069@nixpkgs.nixlore.dev>
In-Reply-To: <279253@nixpkgs.nixlore.dev>
References: <279253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279253#issuecomment-1915604069
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS test failing is a known issue, the Nix backend was disabled because /nix/store was remounted rw #177946

We might as well merge this, it cannot really be more broken than what it is today :sweat_smile:
