From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] uhd: 4.6.0.0 -> 4.7.0.0
Date: Thu, 17 Oct 2024 17:08:28 +0000
Message-ID: <349079.c2420070249@nixpkgs.nixlore.dev>
In-Reply-To: <349079@nixpkgs.nixlore.dev>
References: <349079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349079#issuecomment-2420070249
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why `hydra-check` says that `gnuradio` packages fail to build due to dependencies... Also locally it starts building right away (didn't have time to see it through), I'll ask ofborg in the meantime:

@ofborg build gnuradio

@ofborg build gnuradio3_8
