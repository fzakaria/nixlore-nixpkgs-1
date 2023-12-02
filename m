From: "tcurdt" <tcurdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy tls internal not working
Date: Sat, 02 Dec 2023 17:45:53 +0000
Message-ID: <270297.c1837212972@nixpkgs.nixlore.dev>
In-Reply-To: <270297@nixpkgs.nixlore.dev>
References: <270297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270297#issuecomment-1837212972
X-GitHub-Login: tcurdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, what I learned: `environment.systemPackage` will not make tit available to the service.

I guess the question is whether caddy can work without installing the root cert via `caddy trust` or not.
For dev testing I really don't care about the cert chain 😔

I opened a help ticket at https://caddy.community/t/tls-internal-not-working/21856
