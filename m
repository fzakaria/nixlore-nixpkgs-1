From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FIDO2 LUKS using systemd-cryptenroll is broken
Date: Mon, 29 Jul 2024 20:08:21 +0000
Message-ID: <329135.c2256803344@nixpkgs.nixlore.dev>
In-Reply-To: <329135@nixpkgs.nixlore.dev>
References: <329135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329135#issuecomment-2256803344
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `loading "/nix/store/hcqgq3y96k0izmffsnaqb2himwspq1br-pscslite-2.1.0-lib/lib/libpcsclite_real.so.1" failed: /nix/store/hcqgq3y96k0izmffsnaqb2himwspq1br-pscslite-2.1.0-lib/lib/libpcsclite_real.so.1: cannot open shared object file: No such file or directory`

I believe this part is a red herring, as the fido2 test on hydra succeeds with the same output in the log: https://hydra.nixos.org/build/267521468/log

I'm unsure what the problem is here, and I'm not sure how to experiment with it, given I don't have any yubikeys
