From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minigalaxy: 1.2.2 -> 1.3.0
Date: Sun, 21 Apr 2024 16:57:49 +0000
Message-ID: <294275.c2068134114@nixpkgs.nixlore.dev>
In-Reply-To: <294275@nixpkgs.nixlore.dev>
References: <294275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294275#issuecomment-2068134114
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with v1.2.6:
![image](https://github.com/NixOS/nixpkgs/assets/74491719/5e9d630e-e2e0-4e96-b3bd-877b621b40ba)

with v.1.2.2:
![image](https://github.com/NixOS/nixpkgs/assets/74491719/aa1ef841-3895-40f2-9490-52b8c436f7d3)

I ran them both with `env -i WAYLAND_DISPLAY=$WAYLAND_DISPLAY DISPLAY=$DISPLAY LOCALE_ARCHIVE=$LOCALE_ARCHIVE` (`-i` removes any environment variables, but some are still needed so i re-add them) to remove as much impurities as possible. I don't really know what else to do.
