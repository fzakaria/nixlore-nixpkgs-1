From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-shell trying to execute /bin/bash in loop
Date: Mon, 15 Jul 2024 07:46:24 +0000
Message-ID: <326886.c2227884774@nixpkgs.nixlore.dev>
In-Reply-To: <326886@nixpkgs.nixlore.dev>
References: <326886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326886#issuecomment-2227884774
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's it! It looks like the problem comes from `gnomeExtensions.system-monitor-next`. The version shipped with NixOS 24.05 doesn't include https://github.com/mgalgs/gnome-shell-system-monitor-applet/commit/687bee11a9911eca39e5e4562234631a0203fae5.
