From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: Add enable option
Date: Fri, 02 May 2025 22:20:50 +0000
Message-ID: <403687.c2848211427@nixpkgs.nixlore.dev>
In-Reply-To: <403687@nixpkgs.nixlore.dev>
References: <403687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403687#issuecomment-2848211427
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On top of that, I'm sure there are countless other modules that make the assumption that these options work. You need to look through and find all the ones that need assertions to be added.

Better yet, just add assertions in the networking modules that none of the options are set anywhere. We did this for systemd initrd with the `boot.initrd.*Commands` options that aren't supported.
