From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma6: nuke sycoca on activation
Date: Sun, 14 Apr 2024 08:58:02 +0000
Message-ID: <292748.c2053973074@nixpkgs.nixlore.dev>
In-Reply-To: <292748@nixpkgs.nixlore.dev>
References: <292748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292748#issuecomment-2053973074
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me deleting sycoca files breaks launching applications. Some icons go blank and trying to launch broken apps does nothing or shows notifications with errors like these: `Unknown application folder.` `Could not read file preferred://filemanager` And sometimes this crashes Plasma in `KSycocaFactory::allEntries()`, after which it's working again.

I too have all of this. Except, after running `plasmashell --replace` I can launch applications again, but the active instances aren't picked up (i.e. I can't see them) by the icons-only task manager.
