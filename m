From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-pdlib-1.1.0/lib/php/extensions/pdlib.so: undefined symbol: cblas_strsm when nextcloud-occ is used
Date: Mon, 28 Oct 2024 14:53:32 +0000
Message-ID: <318913.c2441818525@nixpkgs.nixlore.dev>
In-Reply-To: <318913@nixpkgs.nixlore.dev>
References: <318913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318913#issuecomment-2441818525
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the work, I can indeed confirm that also on nixos-24.05 when overriding pdlib with the version from from unstable it works, i.e., the issue seems to not lie within php.
I am not sure whether it is worth it this late in the cycle, but maybe the newer pdlib would be nice to be backportet to nixos-24.05, what do you think?
