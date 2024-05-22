From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: update to 19.0.0-unstable-2024-06-12
Date: Wed, 22 May 2024 07:49:06 +0000
Message-ID: <304141.c2124102628@nixpkgs.nixlore.dev>
In-Reply-To: <304141@nixpkgs.nixlore.dev>
References: <304141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304141#issuecomment-2124102628
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Could it be possible that the issue's caused by the updated `gnu-install-dirs` patch?
> 
> Unlikely, the update only really updates the patch so that it could apply right. Still functions the same as what we already have.

Gotcha! I finally overrode `libunwind`, but the same fix sadly doesn't seem to work for it.
