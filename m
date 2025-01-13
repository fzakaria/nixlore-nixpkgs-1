From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile: fix strictDeps build
Date: Mon, 13 Jan 2025 13:14:00 +0000
Message-ID: <373209.c2587074439@nixpkgs.nixlore.dev>
In-Reply-To: <373209@nixpkgs.nixlore.dev>
References: <373209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373209#issuecomment-2587074439
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It uses the existing discovered Lua executable to read out the system's default `package.path` (so we can use the same on in the built in internal Lua VM)

So we would need some "lua.luaOnBuildForHost" to ensure this path is correct. Or a configure option for that path.
(By the way, the "host" is where the package will run. The "build" platform is where the package is built. "target" is only relevant for compilers.)
