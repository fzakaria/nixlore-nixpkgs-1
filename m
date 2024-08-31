From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu_xen: sync with xen meta attributes
Date: Sat, 31 Aug 2024 14:39:41 +0000
Message-ID: <337253.c2322919051@nixpkgs.nixlore.dev>
In-Reply-To: <337253@nixpkgs.nixlore.dev>
References: <337253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337253#issuecomment-2322919051
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, my reasoning is that `qemu_xen` isn't exactly a normal package dependency or a dependent package. It's the QEMU part of Xen, and useless if you aren't using Xen. It's also not exactly a realistic overview of maintainership, as the QEMU maintainers don't maintain Xen, despite your names being present in `qemu_xen`. If there's ever a bug report for `qemu_xen` specifically, the report would mention two maintainers that don't exactly have any way to fix the package, as any issues would most likely be with Xen itself.
