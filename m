From: "zane-weissman" <zane-weissman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geoclue2 failing to find /etc/geoclue/conf.d
Date: Mon, 02 Dec 2024 16:47:13 +0000
Message-ID: <327464.c2512131734@nixpkgs.nixlore.dev>
In-Reply-To: <327464@nixpkgs.nixlore.dev>
References: <327464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327464#issuecomment-2512131734
X-GitHub-Login: zane-weissman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we back port that fix from #352480 to 24.05?

Not sure what the backporting policy is for nixpkgs, but in the meantime you can easily [include a package from the unstable channel.](https://discourse.nixos.org/t/2-channels-in-1-system-is-it-possible/10679/2)
