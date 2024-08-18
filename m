From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin shows `install: skipping file '/dev/fd/63', as it was replaced while being copied` when building derivations
Date: Sun, 18 Aug 2024 13:28:15 +0000
Message-ID: <335016.c2295263016@nixpkgs.nixlore.dev>
In-Reply-To: <335016@nixpkgs.nixlore.dev>
References: <335016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335016#issuecomment-2295263016
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like `install` on linux is fine with this idea, but macos is not:

https://debbugs.gnu.org/cgi/bugreport.cgi?bug=70411

Someone sent a feedback to Apple, but who knows if/when the underlying issue in XNU will be fixed.
