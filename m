From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: copilot-language-server-fhs: Can't build on darwin
Date: Tue, 27 May 2025 16:10:07 +0000
Message-ID: <408666.c2913160614@nixpkgs.nixlore.dev>
In-Reply-To: <408666@nixpkgs.nixlore.dev>
References: <408666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408666#issuecomment-2913160614
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't want to introduce another reason for a mismatch between our systems.

I see, good point.

> Do you have any other packages which use the stdenvNoCC or fhs versions of packages.

I don't think I do. At least, I don't see any of those in `/nix/store/*` files.

> Maybe we need to include such a host in this part of the package.nix

I'm fine testing that.
