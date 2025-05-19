From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/clevis: stage-1-init: /init: line 570: clevis: not found
Date: Mon, 19 May 2025 11:22:57 +0000
Message-ID: <389750.c2890646739@nixpkgs.nixlore.dev>
In-Reply-To: <389750@nixpkgs.nixlore.dev>
References: <389750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389750#issuecomment-2890646739
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you. I am working on a fix, but in the meanwhile, I'll reiterate that one solution to this problem is to migrate to systemd initrd (`boot.initrd.systemd.enable`).
