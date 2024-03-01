From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] corretto: fix Darwin build
Date: Fri, 01 Mar 2024 13:36:32 +0000
Message-ID: <290808.c1973219094@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808#issuecomment-1973219094
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @pcasaretto , thanks for chiming in. Well yes, I think fixing the build locally would be great. I can only guess from here. Thanks for adding the run log. I am blindly guessing: Maybe adding `xcode` would do the trick, maybe adding Foundation? Some hints from my side: 
* https://github.com/NixOS/nixpkgs/issues/32105
* https://github.com/SerenityOS/serenity/issues/20946
* https://github.com/corretto/corretto-11/blob/develop/make/autoconf/basic.m4#L306

Mind the [comment above](https://github.com/NixOS/nixpkgs/pull/290808#issuecomment-1962759871), too.
