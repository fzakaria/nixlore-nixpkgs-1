From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpitPlugins.cockpit-machines: init at 323
Date: Mon, 03 Mar 2025 14:52:16 +0000
Message-ID: <357323.c2694662896@nixpkgs.nixlore.dev>
In-Reply-To: <357323@nixpkgs.nixlore.dev>
References: <357323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357323#issuecomment-2694662896
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this still active? Wondering if there's anything I could help here.

Not sure if it would work today. BTW cockpit stuff is kinda hard to test without applying in a system configuration. And sometimes it has hardcoded FHS stuff that must be patched out or it will fail.
