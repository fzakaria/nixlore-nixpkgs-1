From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/xserver: keyboard compilation relies on the presence of `/bin/sh`
Date: Fri, 17 Oct 2025 14:42:59 +0000
Message-ID: <419829.c3415889691@nixpkgs.nixlore.dev>
In-Reply-To: <419829@nixpkgs.nixlore.dev>
References: <419829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419829#issuecomment-3415889691
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patching X.org should be relatively simple, glibc on the other hand must be done carefully to avoid breaking bootstrap or creating dependency cycles. Maybe 2025 will be the year to finally get rid of this.
