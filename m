From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Fri, 31 May 2024 17:26:19 +0000
Message-ID: <294504.c2142690078@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2142690078
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it seems you don't have the `libpq` library at the top level,
> [..]
> Please let me know what I should be running

Right, I removed that. Please just build plain `postgresql` and/or `postgresql_jit`. I wasn't able to build the dependencies for the latter the last time. I am currently building `postgresql`.
