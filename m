From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: cuda 12.x fix missing <nv/target> headers
Date: Tue, 17 Oct 2023 15:11:06 +0000
Message-ID: <261653.c1766621333@nixpkgs.nixlore.dev>
In-Reply-To: <261653@nixpkgs.nixlore.dev>
References: <261653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261653#issuecomment-1766621333
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 261653 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.9" ]; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
