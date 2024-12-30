From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.CryptDES: fix build with gcc14
Date: Mon, 30 Dec 2024 12:14:18 +0000
Message-ID: <369129.c2565406124@nixpkgs.nixlore.dev>
In-Reply-To: <369129@nixpkgs.nixlore.dev>
References: <369129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369129#issuecomment-2565406124
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this will hopefully fix smokeping failing to build since https://github.com/NixOS/nixpkgs/pull/356812.

nixpkgs-review is behaving a bit oddly for me, but `nixpkgs-review rev HEAD -b nixos-unstable` appears to have successfully finished:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :white_check_mark: 52 packages built:

- fusionInventory
- glpi-agent
- ikiwiki
- ikiwiki-full
- lanraragi
- munin
- nagiosPlugins.check_nwc_health
- nagiosPlugins.check_ups_health
- nagiosPlugins.manubulon-snmp-plugins
- ocsinventory-agent
- ocsinventory-agent.devdoc
- perl538Packages.AltCryptRSABigInt
- perl538Packages.AltCryptRSABigInt.devdoc
- perl538Packages.AuthenPassphrase
- perl538Packages.AuthenPassphrase.devdoc
- perl538Packages.CatalystControllerHTMLFormFu
- perl538Packages.CatalystControllerHTMLFormFu.devdoc
- perl538Packages.CryptDES
- perl538Packages.CryptDES.devdoc
- perl538Packages.CryptDES_EDE3
- perl538Packages.CryptDES_EDE3.devdoc
- perl538Packages.CryptOpenPGP
- perl538Packages.CryptOpenPGP.devdoc
- perl538Packages.HTMLFormFuMultiForm
- perl538Packages.HTMLFormFuMultiForm.devdoc
- perl538Packages.NetSNMP
- perl538Packages.NetSNMP.devdoc
- perl538Packages.TaskCatalystTutorial
- perl538Packages.TaskCatalystTutorial.devdoc
- perl538Packages.TieEncryptedHash
- perl538Packages.TieEncryptedHash.devdoc
- perl540Packages.AltCryptRSABigInt
- perl540Packages.AltCryptRSABigInt.devdoc
- perl540Packages.AuthenPassphrase
- perl540Packages.AuthenPassphrase.devdoc
- perl540Packages.CatalystControllerHTMLFormFu
- perl540Packages.CatalystControllerHTMLFormFu.devdoc
- perl540Packages.CryptDES
- perl540Packages.CryptDES.devdoc
- perl540Packages.CryptDES_EDE3
- perl540Packages.CryptDES_EDE3.devdoc
- perl540Packages.CryptOpenPGP
- perl540Packages.CryptOpenPGP.devdoc
- perl540Packages.HTMLFormFuMultiForm
- perl540Packages.HTMLFormFuMultiForm.devdoc
- perl540Packages.NetSNMP
- perl540Packages.NetSNMP.devdoc
- perl540Packages.TaskCatalystTutorial
- perl540Packages.TaskCatalystTutorial.devdoc
- perl540Packages.TieEncryptedHash
- perl540Packages.TieEncryptedHash.devdoc
- smokeping
