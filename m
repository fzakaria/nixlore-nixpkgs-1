From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/buffyboard: init
Date: Fri, 06 Dec 2024 10:21:38 +0000
Message-ID: <358941.c2522754615@nixpkgs.nixlore.dev>
In-Reply-To: <358941@nixpkgs.nixlore.dev>
References: <358941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358941#issuecomment-2522754615
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, we already have an unl0kr package / module, which supports entering LUKS passwords during boot. I think this PR probably needs to replace those with this.

I agree that both are kind of two sides of the same coin and are distributed by the same package but it's out of the scope of this PR (since buffyboard is for TTY and unl0kr is for unlocking disks on boot).

After this PR goes through I'll look on testing the buffybox package (the unl0kr binary), since there seems to be a patch regarding DRM (in which maybe we won't need to restrict early video loading anymore) in the current rev
