From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Package] Added DITA-OT Package
Date: Thu, 21 Mar 2024 07:25:00 +0000
Message-ID: <295432.c2011369928@nixpkgs.nixlore.dev>
In-Reply-To: <295432@nixpkgs.nixlore.dev>
References: <295432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295432#issuecomment-2011369928
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know probably how to do something like `platforms = inherit everything from jdk17`? That would probably be better than just doing `lib.platforms.all`.

You should be able to say `platforms = jdk17.meta.platforms`: [example](https://github.com/NixOS/nixpkgs/blob/b3bced21a8acebb9e8777c5af8de851c49d8637e/pkgs/games/graphwar/default.nix#L63). `inherit (jdk17.meta) platforms` should also work.
