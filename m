From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ldc: 1.36.0 -> 1.38.0, clean up
Date: Fri, 07 Jun 2024 07:03:48 +0000
Message-ID: <293417.c2154221002@nixpkgs.nixlore.dev>
In-Reply-To: <293417@nixpkgs.nixlore.dev>
References: <293417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293417#issuecomment-2154221002
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 293417` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)
>
>   1 package marked as broken and skipped:
>
>
- inochi-session
>
>
>
>   15 packages built:
>
>
- Literate
>
- btdu
>
- dstep
>
- dtools
>
- dub
>
- gtkd
>
- inochi-creator
>
- ldc
>
- luneta
>
- onedrive
>
- onedrivegui
>
- onedrivegui.dist
>
- rund
>
- serve-d
>
- tilix
>
>

I read something about aarch64 support being dropped for inochi, but thought it would be only for next major release.
One of the two was already failing for aarch64 so it was already marked as broken.
Perhaps the supported platforms should be narrowed instead. I'll look into it later.

Edit: nevermind, I just misinterpreted the output of `nixpkgs-review`'s notion of being marked as broken. In this case, everything's fine
