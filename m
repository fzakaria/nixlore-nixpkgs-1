From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `python3Packages.numpy_2` cross build
Date: Mon, 23 Dec 2024 10:08:57 +0000
Message-ID: <367574.c2559357835@nixpkgs.nixlore.dev>
In-Reply-To: <367574@nixpkgs.nixlore.dev>
References: <367574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367574#issuecomment-2559357835
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the notification! I asked for help on Discourse ^ . If I won't get help, in the worst case we can mark it as broken when `stdenv.hostPlatform != stdenv.buildPlatform`, or do something else.
