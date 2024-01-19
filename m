From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openblas: 0.3.25 -> 0.3.26
Date: Fri, 19 Jan 2024 12:11:14 +0000
Message-ID: <278429.c1900304806@nixpkgs.nixlore.dev>
In-Reply-To: <278429@nixpkgs.nixlore.dev>
References: <278429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278429#issuecomment-1900304806
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for ccing me. I am mostly worrying that scipy will continue to cross compile. Hence, I spawned on my office machine a `nix build -Lf. pkgsCross.armv7l-hf-multiplatform.python3.pkgs.scipy` on this branch. I'll notify you on Saturday or Sunday how did it go.
