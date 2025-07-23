From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: create erofs with hard-dereference flag
Date: Wed, 23 Jul 2025 19:24:58 +0000
Message-ID: <395494.c3109856961@nixpkgs.nixlore.dev>
In-Reply-To: <395494@nixpkgs.nixlore.dev>
References: <395494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395494#issuecomment-3109856961
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm just looking for one that can exercise this code path at all, not one that would fail prior to this PR and pass afterwards.

~~If I understand it correctly, this is used nearly everywhere in nixpkgs where VMs are started with qemu, say, nixos vm tests etc.~~

Never mind, we need a tests that uses erofs, so something with `virtualisation.useNixStoreImage = true;`
