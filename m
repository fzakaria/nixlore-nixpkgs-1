From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unl0kr: add settings to the unl0kr module
Date: Fri, 06 Sep 2024 21:54:33 +0000
Message-ID: <339787.c2334860635@nixpkgs.nixlore.dev>
In-Reply-To: <339787@nixpkgs.nixlore.dev>
References: <339787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339787#issuecomment-2334860635
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If anyone wants to strip down the list they're free to use lib.lists.remove when they define boot.initrd.kernelModules

not really. The module system doesn't have a way to *remove* definitions from another module, other than using `mkForce` to override the value completely (which means copying any other definitions that you would have needed to keep).
