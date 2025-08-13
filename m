From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plymouth-tpm2-totp: init
Date: Wed, 13 Aug 2025 00:16:40 +0000
Message-ID: <424861.c3181676674@nixpkgs.nixlore.dev>
In-Reply-To: <424861@nixpkgs.nixlore.dev>
References: <424861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424861#issuecomment-3181676674
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A documentation on how to set it up would be great though

The [`tpm2-totp` README](https://github.com/tpm2-software/tpm2-totp/blob/master/README.md) is pretty good. The exact setup commands are a bit situational. For NixOS, the steps are:

1. Set up `tpm2-totp` (however you like)
2. Set `boot.plymouth.tpm2-totp.enable = true`

Maybe the option description should mention that `tpm2-totp` setup has to be done separately?
