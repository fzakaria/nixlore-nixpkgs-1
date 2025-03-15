From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: add xorg option
Date: Sat, 15 Mar 2025 19:53:37 +0000
Message-ID: <388902.c2726967952@nixpkgs.nixlore.dev>
In-Reply-To: <388902@nixpkgs.nixlore.dev>
References: <388902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388902#issuecomment-2726967952
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not a big fan of it either, but I do think there is some value here in letting users have a true "Xorg-less" desktop environment.

Well, it won’t be “Xorg-less” because everything else still depends on it. And at that point, I would probably prefer the easier solution of disabling it in GDM.

And having a module that removes it everywhere would not be worth the substantial effort IMO.

Hopefully, it will be removed from the DE upstream in 49 or 50. But apps will still without a doubt continue to support X for many years.
