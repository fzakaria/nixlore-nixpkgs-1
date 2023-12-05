From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: pkgs.nixos
Date: Tue, 05 Dec 2023 20:38:39 +0000
Message-ID: <270294.c1841576806@nixpkgs.nixlore.dev>
In-Reply-To: <270294@nixpkgs.nixlore.dev>
References: <270294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270294#issuecomment-1841576806
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe some sort of blueprint object, like what `evalModules` returns? Otherwise it's far too easy to do something needlessly expensive. As in call-by-need ;)
Actually maybe that's the logical conclusion of https://github.com/NixOS/nixpkgs/pull/231940 then, to always use that for Nixpkgs invocations.

Until we have that though, I think sometimes forbidding overlays is valid, and actually really good because it stops overlay interference, radically. Most things don't even need to be an overlay.

> become a user later

Not sure actually what you mean here.
