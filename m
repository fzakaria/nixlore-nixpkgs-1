From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ventoy*: Questionable upstream
Date: Thu, 08 May 2025 07:16:32 +0000
Message-ID: <404663.c2862026765@nixpkgs.nixlore.dev>
In-Reply-To: <404663@nixpkgs.nixlore.dev>
References: <404663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404663#issuecomment-2862026765
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I love all the talk about blobless, but when it comes to actually putting it in practice, we slowly look away(from [xz](https://github.com/NixOS/nixpkgs/pull/391569))
Even https://github.com/NixOS/nixpkgs/pull/227914 was copied from guix.

Instead of talking about removing ventoy because of some stupid blobs when there are so many packages in nixpkgs that are proprietary, chrome..., it would be more benefic for the nixos community that cares about this, to give a helping hand to the ventoy author to get a blobless reproducible build since that's what nix is all about, right? reproducibility

You can clearly see that the author is looking into solutions here: https://github.com/ventoy/Ventoy/issues/3224#issuecomment-2861238487, and this could be the chance for nix to become a bigger part of how they build their software.
