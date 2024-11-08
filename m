From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix lima vz support by forcing Apple SDK 15 usage
Date: Fri, 08 Nov 2024 18:07:43 +0000
Message-ID: <354552.c2465461694@nixpkgs.nixlore.dev>
In-Reply-To: <354552@nixpkgs.nixlore.dev>
References: <354552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354552#issuecomment-2465461694
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You want `buildInputs` , not `nativeBuildInputs`.

If the SDK version QEMU is built with matters, it should be changed in the QEMU package rather than overridden here.
