From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfce.thunar-vcs-plugin: init at 0.3.0
Date: Tue, 18 Feb 2025 13:47:03 +0000
Message-ID: <382545.c2665768644@nixpkgs.nixlore.dev>
In-Reply-To: <382545@nixpkgs.nixlore.dev>
References: <382545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382545#issuecomment-2665768644
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback! I added a flag to enable Subversion support (which seems to have been the only missing optional dependency aside from libs for Subversion - Git seems to always work). I decided to have it default to false since Subversion seems rather niche to me, but let me know if I should change that.

I also removed the redundant explicit invocation of `./autogen.sh`. Notably, this has been taken from [thunar-archive-plugin](https://github.com/NixOS/nixpkgs/blob/f8f410cbc10ab9320d49a22530c4a51db021cc02/pkgs/desktops/xfce/thunar-plugins/archive/default.nix#L30-L32). Perhaps, we should also remove it there.
