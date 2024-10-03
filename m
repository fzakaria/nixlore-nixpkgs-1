From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jbigkit: add Archlinux patches, build shared object, set broken on Darwin
Date: Thu, 03 Oct 2024 10:37:04 +0000
Message-ID: <345659.c2391079629@nixpkgs.nixlore.dev>
In-Reply-To: <345659@nixpkgs.nixlore.dev>
References: <345659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345659#issuecomment-2391079629
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t want to block security fixes, but I would be sad to see diffoscope break on Darwin as it is very useful. It should be possible to apply the other patches without the shared library one, right? I would much prefer that for now if you don’t feel like incorporating a couple‐line platform conditional for the shared library target.

Anyway if this is merged I’ll probably just fix it myself later but I’m trying to focus on making sure the Darwin SDK rework makes the next `staging` cycle right now.
