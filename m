From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localsend: goes black after sending a file
Date: Wed, 06 Nov 2024 18:12:58 +0000
Message-ID: <354044.c2460461817@nixpkgs.nixlore.dev>
In-Reply-To: <354044@nixpkgs.nixlore.dev>
References: <354044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354044#issuecomment-2460461817
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is because we had to move to unstable version because the version of Flutter that localsend was using was dropped from nixpkgs. It's likely that at some point a commit was introduced that caused this bug and a later commit fixed it. But no tag actually had said bug.

Ah, that would make sense.
