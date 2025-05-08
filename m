From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ventoy*: Questionable upstream
Date: Thu, 08 May 2025 08:58:03 +0000
Message-ID: <404663.c2862290799@nixpkgs.nixlore.dev>
In-Reply-To: <404663@nixpkgs.nixlore.dev>
References: <404663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404663#issuecomment-2862290799
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I love all the talk about blobless, but when it comes to actually putting it in practice, we slowly look away(from [xz](https://github.com/NixOS/nixpkgs/pull/391569)) Even [#227914](https://github.com/NixOS/nixpkgs/pull/227914) was copied from guix.
> 
> Instead of talking about removing ventoy because of some stupid blobs when there are so many packages in nixpkgs that are proprietary, chrome..., it would be more benefic for the nixos community that cares about this, to give a helping hand to the ventoy author to get a blobless reproducible build since that's what nix is all about, right? reproducibility
> 
> You can clearly see that the author is looking into solutions here: [ventoy/Ventoy#3224 (comment)](https://github.com/ventoy/Ventoy/issues/3224#issuecomment-2861238487), and this could be the chance for nix to become a bigger part of how they build their software.

Absolutely nobody here said anything about Stallmanism blobless. Please read into the issues properly. 

tl;dr: The original issue was raised over a year ago. The new issue you linked is from yesterday after a similar issue was raised about the proprietary product, which entails reckless security practices as well as virustotal hits. Upstream trust has been breached ever since the first issue was ignored. This trust should only be considered restored when upstream established a proper build system for the dependencies and ventoy itself with only the bare minimum blobs required.
