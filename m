From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dmd
Date: Thu, 21 Nov 2024 22:51:29 +0000
Message-ID: <350898.c2492517353@nixpkgs.nixlore.dev>
In-Reply-To: <350898@nixpkgs.nixlore.dev>
References: <350898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350898#issuecomment-2492517353
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DMD in nixpkgs must be updated to 2.110.0 to receive Andrei Horodniceanu's fix, which has for some reason not been released yet.

I've ported his fix to nixpkgs in #351090.
