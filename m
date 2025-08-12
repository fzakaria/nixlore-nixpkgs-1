From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plymouth-tpm2-totp: init
Date: Tue, 12 Aug 2025 14:45:00 +0000
Message-ID: <424861.r3111107748@nixpkgs.nixlore.dev>
In-Reply-To: <424861@nixpkgs.nixlore.dev>
References: <424861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424861#pullrequestreview-3111107748
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on my laptop like this:
1 run `nix shell nixpkgs#tpm2-totp -c sudo tpm2-totp generate`
2 save the secret
3 run `nix shell nixpkgs#tpm2-totp -c sudo tpm2-totp calculate`
4 compare the codes
5 enable `boot.plymouth.tpm2-totp.enable`
6 reboot
7 compare the codes

A documentation on how to set it up would be great though

Reviewed-by: misuzu <misuzu@users.noreply.github.com>
