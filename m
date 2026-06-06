From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwarden-desktop: unlock with pin, sync notification and font size are problematic
Date: Sat, 06 Jun 2026 22:49:05 +0000
Message-ID: <378931.c4640684577@nixpkgs.nixlore.dev>
In-Reply-To: <378931@nixpkgs.nixlore.dev>
References: <378931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378931#issuecomment-4640684577
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce the notification text not being readable. This might be due to a theme you have installed or another customization.

I think BitWarden is using the secret service like KDE Wallet to store some token to make the PIN more secure. You probably did not allow BitWarden to access KDE Wallet, hence it fails to access it.

The zoom is probably the one from Electron, so that is either an Electron bug or a missconfiguration in eg. your font settings.
