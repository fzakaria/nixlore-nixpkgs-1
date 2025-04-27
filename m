From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libstemmer: Fix build without "pic" hardening
Date: Sun, 27 Apr 2025 18:08:12 +0000
Message-ID: <401632.c2833575386@nixpkgs.nixlore.dev>
In-Reply-To: <401632@nixpkgs.nixlore.dev>
References: <401632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401632#issuecomment-2833575386
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm putting it back in draft state because this probably isn't a realistic case to be worth fixing.

In the case where this problem was found they were probably just overlaying `stdenv` for pkgsBuildHost and pkgsBuildBuild by mistake.
