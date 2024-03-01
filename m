From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.dnspython: 2.4.2 -> 2.6.1
Date: Fri, 01 Mar 2024 10:45:18 +0000
Message-ID: <289916.c1972955845@nixpkgs.nixlore.dev>
In-Reply-To: <289916@nixpkgs.nixlore.dev>
References: <289916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289916#issuecomment-1972955845
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you look into how we can patch the version on NixOS 23.11?

Nevermind, upstream recommends against backporting, because DoS against a stub resolver is really unlikely. https://github.com/rthalley/dnspython/issues/1051#issuecomment-1949383928
