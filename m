From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu: add user space emulator only variant
Date: Fri, 19 Jul 2024 00:58:41 +0000
Message-ID: <314998.c2237827622@nixpkgs.nixlore.dev>
In-Reply-To: <314998@nixpkgs.nixlore.dev>
References: <314998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314998#issuecomment-2237827622
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jcaesar I believe I have narrowed it down to a QEMU bug: https://gitlab.com/qemu-project/qemu/-/issues/2448 so there's a good chance `openBinary` will be fixed eventually.

Security implications of setting `matchCredentials` is still unclear though.
