From: "Freax13" <Freax13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu: add user space emulator only variant
Date: Fri, 02 Aug 2024 06:13:00 +0000
Message-ID: <314998.c2264637108@nixpkgs.nixlore.dev>
In-Reply-To: <314998@nixpkgs.nixlore.dev>
References: <314998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314998#issuecomment-2264637108
X-GitHub-Login: Freax13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... but at that point you still need to patch some of the dependencies (like [this](https://github.com/jcaesar/sysflake/blob/1eba2f9cb649bd46deeb86d857e8a2fb9187d091/mod/binfmt.nix#L20-L23) or [that](https://github.com/NixOS/nixpkgs/pull/299623)) to actually build it. Should I reword or reorder?

FYI, QEMU [doesn't need the texinfo dependency](https://gitlab.com/qemu-project/qemu/-/commit/df07c72a74fd43bfc1e6431a19eb3252a3cfe1dd) anymore. Removing the texinfo dependency also removes the implicit dependency on perl.
