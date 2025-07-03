From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: add arch64-linux support
Date: Thu, 03 Jul 2025 20:06:32 +0000
Message-ID: <422060.c3033486094@nixpkgs.nixlore.dev>
In-Reply-To: <422060@nixpkgs.nixlore.dev>
References: <422060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422060#issuecomment-3033486094
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we're good to go.

You tested it with a VM, and I tested it with binfmt, which is also using QEMU. Without having aarch64 hardware, this is as good as it will get.
