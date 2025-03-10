From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gnu-efi: 3.0.18 -> 4.0.0, adopt, modernise; gnu-efi_3: init at 3.0.19
Date: Mon, 10 Mar 2025 21:13:28 +0000
Message-ID: <388761.c2711853706@nixpkgs.nixlore.dev>
In-Reply-To: <388761@nixpkgs.nixlore.dev>
References: <388761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388761#issuecomment-2711853706
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IANAL but the extra disclaimer added in the [efilib license](https://github.com/ncroxon/gnu-efi/blob/master/licenses/LICENSE.efilib) to the original BSD-2-Clause license doesn't make it a different license (it only applies to the EFI spec and information on the original website efilib was hosted in, and not the actual software) so I've gone and reverted adding the efilib license to lib/licenses. However, we've discovered in Matrix that GNU-EFI is also licensed under "BSD-Axis Without Modification" but upstream has mistakenly labeled it "BSD-2-Clause".
