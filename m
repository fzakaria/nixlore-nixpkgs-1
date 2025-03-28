From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.luv: 1.48.0-2 -> 1.50.0-1
Date: Fri, 28 Mar 2025 21:27:40 +0000
Message-ID: <393966.c2762570808@nixpkgs.nixlore.dev>
In-Reply-To: <393966@nixpkgs.nixlore.dev>
References: <393966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393966#issuecomment-2762570808
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I noticed that luv is not linked to libuv, but compiled from a vendored libuv (deps/libuv directory). libluv is linked correctly. I don't know how fix it or whether it need to be fixed.
