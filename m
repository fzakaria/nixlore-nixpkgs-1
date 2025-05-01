From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libconfig: 1.7.3 -> 1.8
Date: Thu, 01 May 2025 13:15:49 +0000
Message-ID: <402940.c2844829175@nixpkgs.nixlore.dev>
In-Reply-To: <402940@nixpkgs.nixlore.dev>
References: <402940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402940#issuecomment-2844829175
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says this update broke tests on `i686-linux` (`pkgsi686Linux.libconfig`). Filed upstream bug as:
- https://github.com/hyperrealm/libconfig/issues/259
