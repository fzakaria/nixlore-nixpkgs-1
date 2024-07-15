From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi: Latest kernel grew larger (again) than U-Boot allows
Date: Mon, 15 Jul 2024 11:17:07 +0000
Message-ID: <300328.c2228259347@nixpkgs.nixlore.dev>
In-Reply-To: <300328@nixpkgs.nixlore.dev>
References: <300328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300328#issuecomment-2228259347
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For RK3399 devices such as RockPro64 and Pinebook Pro, per https://github.com/Tow-Boot/U-Boot/pull/3 , https://github.com/Tow-Boot/Tow-Boot/pull/280 and https://github.com/Tow-Boot/Tow-Boot/releases/tag/release-2023.07-007 , this looks to have been fixed in Tow-Boot 2023.07-007.

Thanks to @samueldr and @artemist for fixing this!

I'll leave this open, since the issue still (?) impacts Raspberry Pi.
