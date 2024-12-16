From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/azure: move image-specific configs from azure-common to azure-image, fix console output
Date: Mon, 16 Dec 2024 20:52:43 +0000
Message-ID: <359365.c2546731315@nixpkgs.nixlore.dev>
In-Reply-To: <359365@nixpkgs.nixlore.dev>
References: <359365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359365#issuecomment-2546731315
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot @codgician for the amazing work on bringing more Azure support for NixOS, I think it would be great to not rely on `flakes` until they're stable, I'm not sure if there is a way to expose some kind of flag to let me use `configuration.nix` in order to use channels + `npins` for instance for dependencies.

I'll attempt to do a retest the week-end that is coming (on x86, arm, and also run GRUB).

Would you have also any idea on the process in Azure/MS side to sign the `Lanzaboote` shim ? If we could get SecureBoot + TPM on NixOS image in Azure, as well it would be very nice.
