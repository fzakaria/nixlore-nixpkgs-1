From: "julius-boettger" <julius-boettger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitnuro: add libGL
Date: Wed, 22 May 2024 19:54:59 +0000
Message-ID: <278514.c2125638552@nixpkgs.nixlore.dev>
In-Reply-To: <278514@nixpkgs.nixlore.dev>
References: <278514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278514#issuecomment-2125638552
X-GitHub-Login: julius-boettger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like this bump drops support for previously supported platforms like aarch64-linux and darwin. Were those always broken, or can you add download urls and hashes for those platforms as well?

I don't know if it ever ran on `aarch64-linux` or Darwin, but Gitnuro definitely changed something with [v1.3.0](https://github.com/JetpackDuba/Gitnuro/releases/tag/v1.3.0).

Before that version, they just released a single `Gitnuro-linux-X.X.X.jar`, now they release two binaries for Linux: `Gitnuro-linux-x86_64-X.X.X.jar` and `Gitnuro-linux-arm_aarch64-X.X.X.jar`. 

An extra `Gitnuro-macos-X.X.X.zip` seems to have always existed for Darwin.

At least for the two Linux `jar`s it should be enough to just download the one corresponding to your platform with the correct hash. Don't know about Darwin.
