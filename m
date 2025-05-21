From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: kdePackages.breeze-icons
Date: Wed, 21 May 2025 08:16:22 +0000
Message-ID: <409153.c2897034152@nixpkgs.nixlore.dev>
In-Reply-To: <409153@nixpkgs.nixlore.dev>
References: <409153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409153#issuecomment-2897034152
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this just resource ordering again :(

Yes, looks like it

> Did Qt upstream break it or something?

It seems like it broke in 025441de859c514746c4ca0c837d104ef6cccb11, i.e. between breeze-icons 6.2 and 6.3, https://github.com/KDE/breeze-icons/compare/v6.2.0...v6.3.0
