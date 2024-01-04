From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive broken fira font in lualatex (with fontsetup)
Date: Thu, 04 Jan 2024 17:24:17 +0000
Message-ID: <278718.c1877487729@nixpkgs.nixlore.dev>
In-Reply-To: <278718@nixpkgs.nixlore.dev>
References: <278718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278718#issuecomment-1877487729
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nevermind, your log helped me figure it out. lualatex generates a fontcache in .texlive2022 which resulted in the broken font.
I am not sure if there is anything we can do about this in nix to avoid this.
