From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: enable modesetting by default on driver versions >= 535
Date: Fri, 25 Oct 2024 14:25:51 +0000
Message-ID: <326369.c2437964243@nixpkgs.nixlore.dev>
In-Reply-To: <326369@nixpkgs.nixlore.dev>
References: <326369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326369#issuecomment-2437964243
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also broke Xorg for me, but I'm on `nixos-unstable`. Took a few hours of bisecting to figure that out.
Same fix, and same error message as @lucasew.
My GPU is a `NVIDIA GeForce GTX 1050 Mobile`.
