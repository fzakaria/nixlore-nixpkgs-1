From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynitrokey: 0.4.47 -> 0.4.48
Date: Wed, 17 Jul 2024 12:46:15 +0000
Message-ID: <326251.c2233238973@nixpkgs.nixlore.dev>
In-Reply-To: <326251@nixpkgs.nixlore.dev>
References: <326251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326251#issuecomment-2233238973
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we can probably just relax the version of the dependency in nitrokey-app2 given that there are [very little changes in pynitrokey](https://github.com/Nitrokey/pynitrokey/compare/v0.4.47...v0.4.48).
