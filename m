From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: borgbackup 2.x beta
Date: Thu, 05 Jun 2025 14:17:03 +0000
Message-ID: <414164.c2944658586@nixpkgs.nixlore.dev>
In-Reply-To: <414164@nixpkgs.nixlore.dev>
References: <414164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414164#issuecomment-2944658586
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However borgbackup_2 adds two new python libraries, "borgstore" and "borghash" that I'd also need to "package" somehow.

Those would be added to python3Packages.

Regarding restic, does it have feature parity with Borg nowadays (especially regarding compression) and is it as fast?
