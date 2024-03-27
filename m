From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: fix cross-compilation
Date: Wed, 27 Mar 2024 00:05:24 +0000
Message-ID: <299023.c2021680702@nixpkgs.nixlore.dev>
In-Reply-To: <299023@nixpkgs.nixlore.dev>
References: <299023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299023#issuecomment-2021680702
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just so everyone is on the same page here, @abathur is very close to having resholve working for cross https://github.com/NixOS/nixpkgs/pull/298515. He may have jumped the gun a little with migrating some of these deeper packages, but IMO the resholve approach is gonna be better in the long run, because it is more reliable at catching all the places that need to be patched.
