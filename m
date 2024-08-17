From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _2ship2harkinian: move stormlib's pkg-config to nativeBuildInputs
Date: Sat, 17 Aug 2024 13:47:57 +0000
Message-ID: <335275.r2244102863@nixpkgs.nixlore.dev>
In-Reply-To: <335275@nixpkgs.nixlore.dev>
References: <335275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335275#pullrequestreview-2244102863
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

thanks for fixing. https://github.com/NixOS/nixpkgs/pull/318226 changed cmake so it doesn't search buildInputs when using find_program, just PATH.  stormlib sets strictDeps = true, which is why the build started to fail. thx for fixing.

cc @SomeoneSerge @emilazy for cmake strictDeps related fallout.

Reviewed-by: paparodeo <paparodeo@users.noreply.github.com>
