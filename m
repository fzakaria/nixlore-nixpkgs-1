From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stage-1: no longer able to mount multi-device btrfs
Date: Sun, 05 Nov 2023 15:31:32 +0000
Message-ID: <265668.c1793769296@nixpkgs.nixlore.dev>
In-Reply-To: <265668@nixpkgs.nixlore.dev>
References: <265668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265668#issuecomment-1793769296
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No it doesn't. I had modified the test to not use systemd initrd and thought I removed those changes but it only seems to affect stage-1.
