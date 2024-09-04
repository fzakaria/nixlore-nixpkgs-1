From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unl0kr: 2.0.0 -> 3.2.0
Date: Wed, 04 Sep 2024 22:25:45 +0000
Message-ID: <319126.c2330258497@nixpkgs.nixlore.dev>
In-Reply-To: <319126@nixpkgs.nixlore.dev>
References: <319126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319126#issuecomment-2330258497
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like amdgpu has a conflict with unl0kr regardless.

to be clear, 2.0.0 works for you, but 3.2.0 fails regardless _of `backend=fbdev`/`backend=drm` in `/etc/unl0kr.conf`_?

and does your device show any signs of life in the display before reaching unl0kr (i.e. initrd logging)?
