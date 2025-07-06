From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.functionTo: preserve functionArgs
Date: Sun, 06 Jul 2025 18:43:14 +0000
Message-ID: <386208.c3042333645@nixpkgs.nixlore.dev>
In-Reply-To: <386208@nixpkgs.nixlore.dev>
References: <386208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386208#issuecomment-3042333645
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nixpkgs calls all callables functions. `lib.isFunction` will behave as you expect, though its implementation is different. 

Ah, thanks. I did search lib for __functor, so not sure how I missed lib.isFunction
