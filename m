From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/i18n: LANGUAGE is not processed properly
Date: Wed, 21 May 2025 09:32:21 +0000
Message-ID: <409306.c2897270129@nixpkgs.nixlore.dev>
In-Reply-To: <409306@nixpkgs.nixlore.dev>
References: <409306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409306#issuecomment-2897270129
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In principal I like this direction, but I'm still not convinced that inferring the dialect (e.g in the case of `en`), is possible from within Nix, without knowing a priory the list of available locales (something that would require [IFD](https://nixcademy.com/posts/what-is-ifd-ups-and-downs/)).

I think you misunderstood. My point was that inference should be disallowed (by, well, not having any matching locale to compile) and dialect _must_ be specified explicitly.
