From: "BSFishy" <BSFishy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxc: fix postInstall substitutions
Date: Sun, 05 Jan 2025 19:04:00 +0000
Message-ID: <371051.c2571721266@nixpkgs.nixlore.dev>
In-Reply-To: <371051@nixpkgs.nixlore.dev>
References: <371051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371051#issuecomment-2571721266
X-GitHub-Login: BSFishy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still digging, but it seems like the substitutions for `$out/etc/lxc/lxc` and `$out/libexec/lxc/lxc-net` were fine, but the ones in all the other files break things in a pure installation. I think they would require that a bunch of LXC files need to be installed to `/run/current-system/sw/share` for it to function properly
