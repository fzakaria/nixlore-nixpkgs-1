From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Vulkan 1.3.290
Date: Sun, 08 Sep 2024 04:52:15 +0000
Message-ID: <338599.c2336546434@nixpkgs.nixlore.dev>
In-Reply-To: <338599@nixpkgs.nixlore.dev>
References: <338599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338599#issuecomment-2336546434
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vulkan-headers` won't build on darwin anymore, e.g.
  https://hydra.nixos.org/build/271410784/nixlog/1/tail
  /cc #338840
