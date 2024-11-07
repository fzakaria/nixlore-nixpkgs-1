From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.luit: refactor && migrate to pkgs/by-name
Date: Thu, 07 Nov 2024 18:48:11 +0000
Message-ID: <351492.c2462980398@nixpkgs.nixlore.dev>
In-Reply-To: <351492@nixpkgs.nixlore.dev>
References: <351492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351492#issuecomment-2462980398
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The primary counter argument is
> A lot of these packages are 100% dead upstream (xf86-video-voodoo, font-sun-misc, bitmap, ...), so they have never changed since inclusion in Nixpkgs and don't need any overrides.

So fixing up all of them might not worth the effort.
