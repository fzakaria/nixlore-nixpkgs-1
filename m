From: "lodi" <lodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMFFull: remove legacy CSM attribute, add `tlsSupport`
Date: Thu, 07 Dec 2023 18:33:35 +0000
Message-ID: <272340.c1845901566@nixpkgs.nixlore.dev>
In-Reply-To: <272340@nixpkgs.nixlore.dev>
References: <272340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272340#issuecomment-1845901566
X-GitHub-Login: lodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Incidentally, I noticed that some extra options were added to the OVMF derivation and now `OVMFFull` isn't really "Full".  It's missing a `tlsSupport = true;` line to be the absolute full experience.  I don't personally have any need for any of that extra stuff so I thought `OVMFSecure` would be a good middle ground to support the Windows guest use case.
