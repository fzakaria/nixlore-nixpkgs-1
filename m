From: "ImUrX" <ImUrX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slimevr: init at 0.13.2
Date: Wed, 13 Nov 2024 21:29:01 +0000
Message-ID: <355597.c2474824256@nixpkgs.nixlore.dev>
In-Reply-To: <355597@nixpkgs.nixlore.dev>
References: <355597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355597#issuecomment-2474824256
X-GitHub-Login: ImUrX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently have issues with the webview not rendering correctly but it does work and I'm supposing it happens because GTK shenanigans. I'm guessing if I cherry-pick this commit to my current branch I use for my NixOS it probably will work but I dunno if that's how it's supposed to work or if it is not.

yup seems to work if i cherry pick it and use it with my current nixpkgs, so i guess this is ready for review
