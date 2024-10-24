From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages: Frameworks 6.6 -> 6.7
Date: Thu, 24 Oct 2024 05:19:37 +0000
Message-ID: <347941.c2434323535@nixpkgs.nixlore.dev>
In-Reply-To: <347941@nixpkgs.nixlore.dev>
References: <347941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347941#issuecomment-2434323535
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Falkon is (still) broken by PySide things, kotatogram-desktop is broken by Qt 6.8 but the fixes will probably trickle down from upstream tdesktop eventually.

I saw it's already fixed by you https://github.com/desktop-app/codegen/pull/20.  
Currently, we are waiting for Kotatogram-desktop to use the latest "desktop-app/codegen".  
It is necessary to switch to Qt5 build temporarily for branch nixos-unstable?
