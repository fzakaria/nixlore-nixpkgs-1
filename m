From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix SSH in initrd
Date: Mon, 01 Jul 2024 12:50:56 +0000
Message-ID: <323796.c2200061226@nixpkgs.nixlore.dev>
In-Reply-To: <323796@nixpkgs.nixlore.dev>
References: <323796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323796#issuecomment-2200061226
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What makes the scripted initrd more complex?

Partially my lack of experience with it and with the nuke-refs stuff and lib-copying that's going on in there.

`sshd-session` lives in `libexec`, and I can't figure out a good way to rewrite the reference in the `sshd` binary to point to the one in initrd.
