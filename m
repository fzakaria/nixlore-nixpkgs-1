From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/terminfo: always use buildPlatform's terminfo
Date: Mon, 06 May 2024 01:07:17 +0000
Message-ID: <309108.c2095039053@nixpkgs.nixlore.dev>
In-Reply-To: <309108@nixpkgs.nixlore.dev>
References: <309108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309108#issuecomment-2095039053
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Terminfo files (AFAIK) are small files that contain data about terminal capability, so they should never have any runtime dependencies that would cause any executables or otherwise incompatible outputs

Yes, other distros like Debian also treat terminfo files as arch-independent.  :+1:
