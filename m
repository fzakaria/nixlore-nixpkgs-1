From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [23.11] s2n-tls: 1.3.56 -> 1.4.5
Date: Sat, 27 Apr 2024 10:24:03 +0000
Message-ID: <289328.c2080443862@nixpkgs.nixlore.dev>
In-Reply-To: <289328@nixpkgs.nixlore.dev>
References: <289328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289328#issuecomment-2080443862
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realise this is an old PR, but unless there's a really good reason for it, I think we should avoid a 1.3 -> 1.4 upgrade in the stable branch.

If you really need https://github.com/aws/s2n-tls/pull/4352 in 23.11, my first suggestion would be to try backporting that patch.
