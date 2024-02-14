From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: don't delete the apitoken after its created
Date: Wed, 14 Feb 2024 20:35:06 +0000
Message-ID: <288466.r1881265671@nixpkgs.nixlore.dev>
In-Reply-To: <288466@nixpkgs.nixlore.dev>
References: <288466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288466#pullrequestreview-1881265671
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I totally forgot, that `touch` on an existing file is not modifying the content. Sorry for all the hassle here. (untested, but seems good)

Reviewed-by: Stunkymonkey <Stunkymonkey@users.noreply.github.com>
