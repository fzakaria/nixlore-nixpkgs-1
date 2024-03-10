From: "so-lar-is" <so-lar-is@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sunshine: init
Date: Sun, 10 Mar 2024 18:25:35 +0000
Message-ID: <294641.c1987317779@nixpkgs.nixlore.dev>
In-Reply-To: <294641@nixpkgs.nixlore.dev>
References: <294641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294641#issuecomment-1987317779
X-GitHub-Login: so-lar-is
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It'd be great if this included an `openFirewall` option. Sunshine requires multiple ports, which are defined as offsets from a configurable port, to be opened.  [This](https://docs.lizardbyte.dev/projects/sunshine/en/latest/about/advanced_usage.html#port) describes which ports are necessary, [here](https://gist.github.com/so-lar-is/85cc71eff5d2cf4f5e362a2c17881302#file-sunshine-nix-L746) is how I did it in my implementation.
