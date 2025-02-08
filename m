From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lldb_19
Date: Sat, 08 Feb 2025 23:47:47 +0000
Message-ID: <380196.c2645985661@nixpkgs.nixlore.dev>
In-Reply-To: <380196@nixpkgs.nixlore.dev>
References: <380196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380196#issuecomment-2645985661
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossComputerGuy staging exists to catch failures like this, no? we knew this build failed in staging: https://hydra.nixos.org/build/287121996/log/tail

why didn't we just grep the failed builds for "noBrokenSymlinks"?  why have hydra and do all these expensive builds if no one even cares?
