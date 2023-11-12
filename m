From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: pass EFI variable flags during update too
Date: Sun, 12 Nov 2023 17:29:43 +0000
Message-ID: <266990.c1807190367@nixpkgs.nixlore.dev>
In-Reply-To: <266990@nixpkgs.nixlore.dev>
References: <266990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266990#issuecomment-1807190367
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did find a slight quirk unrelated to this issue in that `bootctl update` will exit with a failure status (and not try to write EFI variables for that matter) if any bootloader executable found does not need to be updated. This shouldn't happen in normal operation though.
