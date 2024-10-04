From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/filesystems: fix special file-systems for systemd-nspawn
Date: Fri, 04 Oct 2024 09:36:17 +0000
Message-ID: <345899.c2393283112@nixpkgs.nixlore.dev>
In-Reply-To: <345899@nixpkgs.nixlore.dev>
References: <345899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345899#issuecomment-2393283112
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually think we want to get rid of `specialFileSystems` at some point.  All these filesystems are already getting mounted by systemd and now that we have systemd in initrd they also get mounted early enough
