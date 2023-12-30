From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxd-agent: fix evaluation regression
Date: Sat, 30 Dec 2023 16:50:33 +0000
Message-ID: <277752.c1872563672@nixpkgs.nixlore.dev>
In-Reply-To: <277752@nixpkgs.nixlore.dev>
References: <277752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277752#issuecomment-1872563672
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this with `nix-build nixos/release-combined.nix -A nixos.lxdVirtualMachineImage`
