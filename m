From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/getty: only include if `config.console.enable == true`
Date: Sat, 17 Jan 2026 18:28:55 +0000
Message-ID: <363533.c3764187576@nixpkgs.nixlore.dev>
In-Reply-To: <363533@nixpkgs.nixlore.dev>
References: <363533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363533#issuecomment-3764187576
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently the kmscon module seems to do some stuff that the `console` module does as well. Namely disabling `systemd-vconsole-setup.service`
> 
> But apart from that I don't see any real incompatibilities here?
> 
> Perhaps we wanna set `console = false` when kmscon is enabled to simplify the code?
> 
> anything else you're worried about @hustlerone ?

I'm asking this cuz kmscon is supposed to replace agetty and stuff. I'll probably look into this after the dust settles
