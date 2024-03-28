From: "lukaslihotzki" <lukaslihotzki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-arm-embedded: broken dependency on python38
Date: Thu, 28 Mar 2024 14:51:14 +0000
Message-ID: <299754.c2025419464@nixpkgs.nixlore.dev>
In-Reply-To: <299754@nixpkgs.nixlore.dev>
References: <299754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299754#issuecomment-2025419464
X-GitHub-Login: lukaslihotzki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, you can use `pkgsCross.arm-embedded.buildPackages.gdb` instead of `gcc-arm-embedded`.
