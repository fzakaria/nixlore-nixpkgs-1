From: "hwspeedy" <hwspeedy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: hardinfo 0.x -> 2.x (new upstream)
Date: Fri, 23 Aug 2024 09:39:54 +0000
Message-ID: <323355.c2306707020@nixpkgs.nixlore.dev>
In-Reply-To: <323355@nixpkgs.nixlore.dev>
References: <323355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323355#issuecomment-2306707020
X-GitHub-Login: hwspeedy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that part is so great - super system.

But how to add the /etc/os-release to the sandbox?

The package is of course not build alike on the last 10 years of distros. Some have features disabled as libraries of that time did not have them, some distros have GTK2 instead of GTK3, same for libsoup2.4/3...

**PS: The /etc/os-release is in the sandbox on Ubuntu 20.04.4 LTS**
