From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-escpr2: fix build problem & 1.1.49 -> 1.2.9
Date: Wed, 20 Dec 2023 17:46:51 +0000
Message-ID: <275009.c1864888051@nixpkgs.nixlore.dev>
In-Reply-To: <275009@nixpkgs.nixlore.dev>
References: <275009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275009#issuecomment-1864888051
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Not sure why that package at all was using busybox instead of the nativebuildinputs its actually using for unpacking the package source.

No idea, probably historical reasons :upside_down_face: 

Merging as this fixes a build failure, cannot test it currently.
That said, are you interested in adding yourself as additional maintainer? I'm happy to help out with answering questions etc. (technically I still use it), though I don't use it that often anymore (and thus can't test it that often) because the printer in question is at my parent's place.
