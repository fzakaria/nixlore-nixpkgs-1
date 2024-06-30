From: "onjen" <onjen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: USB scanner does not work because SANE tries to write to lock file in /nix/store
Date: Sun, 30 Jun 2024 17:19:37 +0000
Message-ID: <273280.c2198626546@nixpkgs.nixlore.dev>
In-Reply-To: <273280@nixpkgs.nixlore.dev>
References: <273280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273280#issuecomment-2198626546
X-GitHub-Login: onjen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the workaround mentioned in https://github.com/NixOS/nixpkgs/issues/273280#issuecomment-1848875571 I'm able to scan on a CanonScan Lide 25 using the sane-plustek backend. Would be great to have this properly fixed.
