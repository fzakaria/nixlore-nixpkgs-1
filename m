From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ibis-framework: 8.0.0 -> 9.0.0
Date: Thu, 02 May 2024 09:19:45 +0000
Message-ID: <308332.c2089991288@nixpkgs.nixlore.dev>
In-Reply-To: <308332@nixpkgs.nixlore.dev>
References: <308332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308332#issuecomment-2089991288
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

disabled tests which fail on macos sandbox (download duckdb extensions) tho they are skipped on linux.

Result of `nixpkgs-review pr 308332` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- python311Packages.ibis-framework
- python311Packages.ibis-framework.dist
