From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zfs: add option to import extra pools during stage 1
Date: Tue, 30 Jul 2024 05:34:12 +0000
Message-ID: <330302.c2257501093@nixpkgs.nixlore.dev>
In-Reply-To: <330302@nixpkgs.nixlore.dev>
References: <330302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330302#issuecomment-2257501093
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@illode Well that's unfortunate. I think we should go ahead and remove the mention of being able to use GUIDs for this from the option descriptions, and we should open an issue requesting future support for that.

> after adding a GUID all my recent NixOS generations had broken stage 2s. They all had the GUID import added retroactively

That... doesn't make any sense. That should definitely be a per-generation thing.
