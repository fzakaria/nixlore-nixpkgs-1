From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] armTrustedFirmwareTools: 2.10.0 -> 2.12.1
Date: Tue, 04 Mar 2025 07:27:14 +0000
Message-ID: <386582.c2696463748@nixpkgs.nixlore.dev>
In-Reply-To: <386582@nixpkgs.nixlore.dev>
References: <386582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386582#issuecomment-2696463748
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, ATF doesn't require a lot of resources and therefore, first priority should be to have native compilation working and use qemu-binfmt emulation in the meanwhile.
