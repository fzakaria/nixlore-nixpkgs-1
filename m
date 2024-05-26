From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lua-resty-jwt: unbreak build
Date: Sun, 26 May 2024 15:43:10 +0000
Message-ID: <314863.r2079675518@nixpkgs.nixlore.dev>
In-Reply-To: <314863@nixpkgs.nixlore.dev>
References: <314863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314863#pullrequestreview-2079675518
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should instead use our version of lua-resty-hmac instead of utilitezing vendoring.
