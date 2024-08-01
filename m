From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu: add user space emulator only variant
Date: Thu, 01 Aug 2024 23:26:44 +0000
Message-ID: <314998.c2264198368@nixpkgs.nixlore.dev>
In-Reply-To: <314998@nixpkgs.nixlore.dev>
References: <314998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314998#issuecomment-2264198368
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[074bb5f](https://github.com/NixOS/nixpkgs/pull/314998/commits/074bb5fa23f6a020bc7e82e2d06f96c53d90b2ba) fixes the static build of qemu itself, but at that point you still need to patch some of the dependencies (like [this](https://github.com/jcaesar/sysflake/blob/1eba2f9cb649bd46deeb86d857e8a2fb9187d091/mod/binfmt.nix#L20-L23) or [that](https://github.com/NixOS/nixpkgs/pull/299623)) to actually build it. Should I reword or reorder?
