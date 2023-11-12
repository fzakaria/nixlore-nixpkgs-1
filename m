From: "EBADBEEF" <EBADBEEF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zxtune: init at r5054
Date: Sun, 12 Nov 2023 23:15:45 +0000
Message-ID: <265519.c1807276420@nixpkgs.nixlore.dev>
In-Reply-To: <265519@nixpkgs.nixlore.dev>
References: <265519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265519#issuecomment-1807276420
X-GitHub-Login: EBADBEEF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 265519` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 
> 1 package built:
> I'm assuming you tested the off-by-default file/audio backends.

Uh oh. You caught me! It doesn't build with SDL2 enabled.
