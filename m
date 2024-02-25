From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/printers: fix empty ppdOptions
Date: Sun, 25 Feb 2024 09:44:58 +0000
Message-ID: <290240.c1962874780@nixpkgs.nixlore.dev>
In-Reply-To: <290240@nixpkgs.nixlore.dev>
References: <290240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290240#issuecomment-1962874780
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> -E   When specified before the -d, -p, or -x options, forces the use of TLS
> encryption on the connection to the scheduler. Otherwise, enables the
> destination and accepts jobs; this is the same as running the cupsaccept(8)
> and cupsenable(8) programs on the destination.
>
>  The double meaning of the -E option is an unfortunate historical oddity.
