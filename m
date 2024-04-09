From: "jensbin" <jensbin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evdi: 1.14.1-unstable-2024-01-30 -> 1.14.4
Date: Tue, 09 Apr 2024 08:20:39 +0000
Message-ID: <299660.c2044421106@nixpkgs.nixlore.dev>
In-Reply-To: <299660@nixpkgs.nixlore.dev>
References: <299660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299660#issuecomment-2044421106
X-GitHub-Login: jensbin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toastal: I know it doesn't help too much. For me it compiles successfully and works with the following kernel packages:
pkgs.linuxPackages_xanmod_latest → 6.7.12
pkgs.linuxPackages_zen → 6.8.2
pkgs.linuxPackages_latest → 6.8.4
