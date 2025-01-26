From: "TanawatJukmongkol" <TanawatJukmongkol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/avahi-daemon: make mdns optional and off by default in nssDatabases.hosts to avoid slow dns resolution
Date: Sun, 26 Jan 2025 06:30:57 +0000
Message-ID: <291108.c2614234810@nixpkgs.nixlore.dev>
In-Reply-To: <291108@nixpkgs.nixlore.dev>
References: <291108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291108#issuecomment-2614234810
X-GitHub-Login: TanawatJukmongkol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> > Related: [iputils/iputils#491](https://github.com/iputils/iputils/issues/491)
> 
> [@Atemu](https://github.com/Atemu) Hello!
> 
> Have you noticed similar issue with other tools besides `ping`? Anyway, as `ping` is so ubiquitous and the full `mdns` (non-minimal) nss module [should be rarely needed](https://lists.fedorahosted.org/archives/list/devel@lists.fedoraproject.org/thread/WCZ73YQYF7ULX674Q72DCJQV7M5C6VRY/?sort=date), it is still helpful to disable that on the nixos side.

A noob here. Both on NixOS and mDNS front.

Not sure if this is the case, but if some people wanted a [custom TLD with Avahi](https://wiki.archlinux.org/title/Avahi#Configuring_mDNS_for_custom_TLD) other than .local, I think mdns (non-minimal) should still be included?
