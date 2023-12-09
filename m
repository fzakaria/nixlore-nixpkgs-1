From: "yannickulrich" <yannickulrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] normaliz: init at 3.10.1
Date: Sat, 09 Dec 2023 15:13:04 +0000
Message-ID: <272530.c1848436333@nixpkgs.nixlore.dev>
In-Reply-To: <272530@nixpkgs.nixlore.dev>
References: <272530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272530#issuecomment-1848436333
X-GitHub-Login: yannickulrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for you review, @h7x4 & @AndersonTorres.

I've mostly used the features of normaliz that were available. Adding nauty and flit is trivial as both are already packaged. Looking at the code, this would add features. However, for arb and antic (both packaged) to be useful, we'd also need need [e-antic](https://github.com/flatsurf/e-antic) which isn't yet packaged. I'm not sure what the correct procedures are but I'd suggest adding nautry & flint now and the others later.
