From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: --add-flags arguments now properly escaped
Date: Sat, 12 Apr 2025 02:24:25 +0000
Message-ID: <397604.c2798393741@nixpkgs.nixlore.dev>
In-Reply-To: <397604@nixpkgs.nixlore.dev>
References: <397604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397604#issuecomment-2798393741
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

made shellcheck happier (by adding more comments disabling it). I really wish I could find a better way to do arg2list but nothing I have tried that is supposed to work, or actually makes sense, seems to actually work other than `eval "$toset=($@)"`.

Ive tried like 50 variations of this with looping over "$@" , or breaking it up into 2 functions and inlining them, and several other things. I can only seem to get this version to work correctly.

We need to get someone to test this on darwin and make sure it still works.
