From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 8.2.2 -> 8.2.3
Date: Wed, 01 May 2024 14:58:32 +0000
Message-ID: <307250.c2088589895@nixpkgs.nixlore.dev>
In-Reply-To: <307250@nixpkgs.nixlore.dev>
References: <307250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307250#issuecomment-2088589895
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update makes QEMU segfault when hibernating a VM, at least in a NixOS test :( 

I filed an issue upstream: https://gitlab.com/qemu-project/qemu/-/issues/2321

But we might want to back out for now?
