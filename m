From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mediathekview does not start correctly
Date: Sat, 08 Feb 2025 17:02:37 +0000
Message-ID: <346892.c2645845608@nixpkgs.nixlore.dev>
In-Reply-To: <346892@nixpkgs.nixlore.dev>
References: <346892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346892#issuecomment-2645845608
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using `mtplayer`. I have a flake that you can use, if you want:

https://github.com/dschrempf/nur-packages/blob/master/pkgs/media/mtplayer/default.nix

```
nix run github:dschrempf/nur-packages#mtplayer
```
Let me know if this does not work!

To be honest, we should probably deprecate MediathekView, and add a derivation for `mtplayer`. However, my derivation is using the compiled source because I didn't want to mess with Gradle downloading millions of dependencies.
