From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: drop build-time dependency on GHC
Date: Fri, 08 Nov 2024 16:55:24 +0000
Message-ID: <354538.r2424371001@nixpkgs.nixlore.dev>
In-Reply-To: <354538@nixpkgs.nixlore.dev>
References: <354538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354538#pullrequestreview-2424371001
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Makes total sense. If we ever come around to doing something like #353490, then the separate `.sh` file would be checked that way.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
