From: "Nairou" <Nairou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-trustme-1.2.0
Date: Mon, 30 Dec 2024 21:08:08 +0000
Message-ID: <369359.c2565916005@nixpkgs.nixlore.dev>
In-Reply-To: <369359@nixpkgs.nixlore.dev>
References: <369359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369359#issuecomment-2565916005
X-GitHub-Login: Nairou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating my flake is how I discovered the error. Appears to be a dependency of `ceph`, used by `qemu`. I'm removing qemu for now to get it to build.

Appears to be related to https://github.com/NixOS/nixpkgs/issues/359723
