From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: drop scripted initrd networking
Date: Mon, 15 Jul 2024 02:50:54 +0000
Message-ID: <287043.c2227621637@nixpkgs.nixlore.dev>
In-Reply-To: <287043@nixpkgs.nixlore.dev>
References: <287043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287043#issuecomment-2227621637
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, the issue was that udev link files are always copied into stage 1. I've made an issue for this, because it isn't clear to me if this is actually needed anymore. https://github.com/NixOS/nixpkgs/issues/326685. We should do some testing and figure out if it can be removed.
