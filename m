From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lintspec: fetch-cargo-vendor-util fails during build
Date: Fri, 21 Mar 2025 14:59:57 +0000
Message-ID: <385366.c2743634606@nixpkgs.nixlore.dev>
In-Reply-To: <385366@nixpkgs.nixlore.dev>
References: <385366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385366#issuecomment-2743634606
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-installing nix from scratch with the determinate-systems installer helped! I had to manually [delete some users and groups](https://nix.dev/manual/nix/2.24/installation/uninstall.html#macos) before re-installing but managed in the end. I can now build packages even with sandbox enabled. So I'm afraid I can't help to reproduce the issue.
