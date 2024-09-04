From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unl0kr: 2.0.0 -> 3.2.0
Date: Wed, 04 Sep 2024 22:35:36 +0000
Message-ID: <319126.c2330268627@nixpkgs.nixlore.dev>
In-Reply-To: <319126@nixpkgs.nixlore.dev>
References: <319126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319126#issuecomment-2330268627
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Looks like amdgpu has a conflict with unl0kr regardless.
> 
> to be clear, 2.0.0 works for you, but 3.2.0 fails regardless _of `backend=fbdev`/`backend=drm` in `/etc/unl0kr.conf`_?
> 
> and does your device show any signs of life in the display before reaching unl0kr (i.e. initrd logging)?

My device displays fine (unless it's a steam deck running jovian nixos), it just frezes/unl0kr doesn't work.

2.0.3+ seems to fail regardless of the backend, and seems to be caused by amdgpu in stage 1
