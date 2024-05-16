From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] castxml: remove strict deps; unbreak darwin
Date: Thu, 16 May 2024 03:53:51 +0000
Message-ID: <311950.c2113976780@nixpkgs.nixlore.dev>
In-Reply-To: <311950@nixpkgs.nixlore.dev>
References: <311950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311950#issuecomment-2113976780
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So many flavors, why are you so salty?

First, I was not aware of this failure until now.
I don't (and I won't) have an Apple M50 machine to play with such a cursed platform.
It is most natural that I will overlook build failures over Darwin.
The best I can do is to play with the cryptic failures from ofBorg -  that can be easily overlooked since the slices allocated to Darwin build machines are ridiculously small.

Second, and related to the first, I depend on the Darwin programmers in order to catch such esoteric failures caused by the Darwin-specific toolchain. That is precisely why [mpv](https://github.com/NixOS/nixpkgs/pull/304349) and [waf](https://github.com/NixOS/nixpkgs/pull/308960) were not merged yet.

Third, I do not have commit powers. 
I don't want to shift the blame, however it is a fact I am unable to burn Nixpkgs until the ashes - - alone.
