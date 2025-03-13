From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_ham: init
Date: Thu, 13 Mar 2025 00:22:22 +0000
Message-ID: <389291.c2719427649@nixpkgs.nixlore.dev>
In-Reply-To: <389291@nixpkgs.nixlore.dev>
References: <389291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389291#issuecomment-2719427649
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao ax25/hamradio kconfig flags sometimes cause breakage as ax25 is under-maintained upstream in Linux itself. We wouldn't want to block the kernel builds in nixpkgs just because this module is lower quality and not maintained well enough.
