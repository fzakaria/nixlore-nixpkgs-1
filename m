From: "alex-robbins" <alex-robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-viewer: Audio doesn't work
Date: Mon, 23 Dec 2024 01:24:44 +0000
Message-ID: <356839.c2558725507@nixpkgs.nixlore.dev>
In-Reply-To: <356839@nixpkgs.nixlore.dev>
References: <356839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356839#issuecomment-2558725507
X-GitHub-Login: alex-robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect complete, fingering this as the first bad commit:

    43f502117020 qemu: 9.1.0 -> 9.1.1 (#350407)

I saw that qemu has since been updated to 9.1.2, so I tried that, and ... yeah, it works.

So, I'm closing this, as the issue disappears with the new qemu version.
