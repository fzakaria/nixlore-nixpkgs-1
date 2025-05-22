From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.opensnitch-ebpf: remove linux.dev references
Date: Thu, 22 May 2025 06:25:20 +0000
Message-ID: <391352.c2900059265@nixpkgs.nixlore.dev>
In-Reply-To: <391352@nixpkgs.nixlore.dev>
References: <391352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391352#issuecomment-2900059265
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's just debug info. You can remove it with `llvm-strip`.
