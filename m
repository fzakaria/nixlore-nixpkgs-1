From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: Ensure 9pnet_virtio module is loaded for shared dirs
Date: Sat, 21 Sep 2024 20:50:02 +0000
Message-ID: <343574.c2365315748@nixpkgs.nixlore.dev>
In-Reply-To: <343574@nixpkgs.nixlore.dev>
References: <343574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343574#issuecomment-2365315748
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my mental model, the kernel was supposed to load these modules on demand when it tries to mount a 9P share, but I guess it doesn't. Did you find out anything about that?
