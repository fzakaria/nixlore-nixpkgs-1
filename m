From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xpadneo
Date: Wed, 18 Dec 2024 15:48:44 +0000
Message-ID: <366090.c2551668560@nixpkgs.nixlore.dev>
In-Reply-To: <366090@nixpkgs.nixlore.dev>
References: <366090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366090#issuecomment-2551668560
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh weird, it seems like it's only broken on nixos-24.05, but not nixos-unstable. Maybe something went wrong back-porting the latest kernel?

I'd recommend just using `linuxPackages_6_11` for now until this is fixed.
