From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: add xorg option
Date: Sat, 15 Mar 2025 15:32:04 +0000
Message-ID: <388902.c2726744864@nixpkgs.nixlore.dev>
In-Reply-To: <388902@nixpkgs.nixlore.dev>
References: <388902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388902#issuecomment-2726744864
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might be better to expose that config option in GDM module instead of all the override shenanigans.

I'm not a big fan of it either, but I do think there is some value here in letting users have a true "Xorg-less" desktop environment. Not sure if that's something in scope for this module, or modules in general though (maybe a global config option...?)
