From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: include fonts from system
Date: Wed, 10 Apr 2024 04:25:28 +0000
Message-ID: <302862.c2046516001@nixpkgs.nixlore.dev>
In-Reply-To: <302862@nixpkgs.nixlore.dev>
References: <302862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302862#issuecomment-2046516001
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the Chinese text the problem is visible enough:

Thanks for the explanation. But my point is that, comparing to the current situation on master, even a random font is better, because there is a non-zero chance that it happens to be readable. But it's zero chance to be readable if everything is tofu.

> Or maybe there is some way to apply the fontconfig to Steam as well, for proper control of the fonts chosen.

Of course, it would be better if we make fontconfig work. But I'm not sure how steam handles font rendering and why it's not working. It seems that `/etc/fonts` does exist in the FHS wrapper environment.
