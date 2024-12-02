From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ananicy: impossible to use ananicy-cpp with bpf enabled on hardened kernel
Date: Mon, 02 Dec 2024 03:17:36 +0000
Message-ID: <360957.c2510478782@nixpkgs.nixlore.dev>
In-Reply-To: <360957@nixpkgs.nixlore.dev>
References: <360957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360957#issuecomment-2510478782
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option could be to add module option `mountTraceFs` which would add a mount from an example and enable `withBpf`.
