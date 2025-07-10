From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: ignores uncomitted changes - different behavior from non-ng
Date: Thu, 10 Jul 2025 11:05:34 +0000
Message-ID: <424014.c3056959457@nixpkgs.nixlore.dev>
In-Reply-To: <424014@nixpkgs.nixlore.dev>
References: <424014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424014#issuecomment-3056959457
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is much more likely that some state from the VM is affecting the activation of the new changes than some bug in `nixos-rebuild-ng` that only affects `build-vm`. Try to clean the VM disk before starting the VM (`rm *.qcow2` in the directory that you're running the VM).
