From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin build failure: elmPackage.elm
Date: Sun, 26 May 2024 18:56:05 +0000
Message-ID: <297775.c2132363902@nixpkgs.nixlore.dev>
In-Reply-To: <297775@nixpkgs.nixlore.dev>
References: <297775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297775#issuecomment-2132363902
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is in dependency chain, not with elm directly. Current workaround is to use  old version of nixpkgs as you've seem to find out.

There likely will be relatively simple solution but testing MacOS builds is very difficult for me so we're waiting for someone with the hardware at hand to fix it.
