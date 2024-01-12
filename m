From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harfbuzz: add mingw32 support
Date: Fri, 12 Jan 2024 18:53:54 +0000
Message-ID: <273663.c1889796232@nixpkgs.nixlore.dev>
In-Reply-To: <273663@nixpkgs.nixlore.dev>
References: <273663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273663#issuecomment-1889796232
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait, `pkgsCross.mingw{32,W64}.harfbuzz` build well on master with #280197 and `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1` passed. Are most of the changes really needed?

Oof. I am not sure. My goal is to get this dependency working for qt6.qtbase. I have a hello world application working with the changes here. I may publish my overlays so the community can upstream/improve the packages
