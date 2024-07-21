From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] creality-print: init at 4.3.7
Date: Sun, 21 Jul 2024 16:12:43 +0000
Message-ID: <308854.c2241700848@nixpkgs.nixlore.dev>
In-Reply-To: <308854@nixpkgs.nixlore.dev>
References: <308854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308854#issuecomment-2241700848
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The file must have been cached from when that procedure wasn't necessary.

I'm guessing either they check the referrer header before allowing a given IP to download the package, or they use a CDN and the server I happened to hit just didn't work at the time.
In either case, to me that points to that url not being the most ideal.

If we are able to build from source that would sidestep the issue.
