From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm: Fix runtime TLS connection to package.elm-lang.org
Date: Tue, 17 Jun 2025 09:19:31 +0000
Message-ID: <414495.c2979604254@nixpkgs.nixlore.dev>
In-Reply-To: <414495@nixpkgs.nixlore.dev>
References: <414495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414495#issuecomment-2979604254
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy 100% agree.

I think this merge (downgrade) is not as big of a problem as it might seem. the TLS client really is used only for contacting packages.elm-lang.org.

That's said definitely preferrable option to me would be:

1. open PR that resolves the compatibility issue upstream
2. use this patch on our side and relax the tls again so that security patches will apply

But I don't think removing elm or marking it as vunerable in meantime is necessary. Of course I'm open to arguments.
