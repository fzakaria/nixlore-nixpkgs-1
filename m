From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Enable Virtualbox guest modules
Date: Thu, 03 Jul 2025 16:55:36 +0000
Message-ID: <421925.c3032942111@nixpkgs.nixlore.dev>
In-Reply-To: <421925@nixpkgs.nixlore.dev>
References: <421925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421925#issuecomment-3032942111
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do other distros do?
> 
> And FWIW: this config change would be fine with me as a kernel package maintainer. :)

Sorry for not adding you as a reviewer. Just added the people from the discussion in #421602.

Quoting comments from the other PR.

@emilazy mentioned:
> Fedora [enabled the upstream version](https://src.fedoraproject.org/rpms/kernel/c/5d7cf4582847852950c9650e68943241cf68468a) this year in their default kernel. Arch enabled it [six years ago](https://gitlab.archlinux.org/archlinux/packaging/packages/linux/-/commit/4ce5aa26d45f2ec30ffb926f3450ae225226dc41). [....]

I've mentioned:
> [Alpine](https://gitlab.alpinelinux.org/alpine/aports/-/blob/master/main/linux-lts/lts.x86_64.config#L2737) enabled them as well.
>
> Edit: OpenSUSE Tumbleweed enabled them too. I couldn't find the source repositories. So I looked into the binary package https://software.opensuse.org/package/kernel-default
>
> I think it's safe to assume that this is the default now.
