From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should virtualisation.disksize be nullable?
Date: Tue, 05 Mar 2024 15:25:35 +0000
Message-ID: <292901.c1979028432@nixpkgs.nixlore.dev>
In-Reply-To: <292901@nixpkgs.nixlore.dev>
References: <292901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292901#issuecomment-1979028432
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't remember why I've set this option to `nullOr ints.positive`. From the commit that added it (https://github.com/NixOS/nixpkgs/commit/310eefffe7a3fbd8054eb79f3a6569c4d0635112) it's clear that null is not handled, so it's probably a mistake.
