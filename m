From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harfbuzz: add mingw32 support
Date: Thu, 11 Jan 2024 05:24:39 +0000
Message-ID: <273663.c1886265175@nixpkgs.nixlore.dev>
In-Reply-To: <273663@nixpkgs.nixlore.dev>
References: <273663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273663#issuecomment-1886265175
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, `pkgsCross.mingw{32,W64}.harfbuzz` build well on master with #280197 and `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1` passed. Are most of the changes really needed?
