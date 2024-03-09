From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: toybox in nativeBuildInputs breaks unpackPhase with local sources
Date: Sat, 09 Mar 2024 01:34:50 +0000
Message-ID: <294134.c1986680169@nixpkgs.nixlore.dev>
In-Reply-To: <294134@nixpkgs.nixlore.dev>
References: <294134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294134#issuecomment-1986680169
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

possible workaround if you absolutely need toybox in your nativeBuildInputs: put `pkgs.coreutils` in the nativeBuildInputs too (before or after i'm not sure, one of them should work though)
