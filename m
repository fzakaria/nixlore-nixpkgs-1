From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Timed out waiting for device /dev/gpt-auto-root.` on aarch64-linux VM (systemd stage 1 + zfs + remote unlocking)
Date: Fri, 08 Mar 2024 13:37:47 +0000
Message-ID: <293586.c1985710319@nixpkgs.nixlore.dev>
In-Reply-To: <293586@nixpkgs.nixlore.dev>
References: <293586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293586#issuecomment-1985710319
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We do have a pr (#282022) that ought to fix this though, since it configures `root=` on the cmdline so that `systemd-gpt-auto-generator` only does the right thing instead of just assuming it should run when it shouldn't.

I've tested https://github.com/NixOS/nixpkgs/pull/282022 on top of https://github.com/NixOS/nixpkgs/commit/9df3e30ce24fd28c7b3e2de0d986769db5d6225d and it seems to fix the issue
