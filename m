From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{borgmatic,proxmox-lxc}: remove deprecated lib.mdDoc
Date: Mon, 12 Aug 2024 15:37:55 +0000
Message-ID: <334161.c2284308450@nixpkgs.nixlore.dev>
In-Reply-To: <334161@nixpkgs.nixlore.dev>
References: <334161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334161#issuecomment-2284308450
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought we removed all of these, but oh ho. Let's be more careful when merging old PRs.

Eh, I wouldn't sweat it. Since `lib.mdDoc` emits a warning, it's pretty loud.
