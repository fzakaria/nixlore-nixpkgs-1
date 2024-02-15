From: "AshleyYakeley" <AshleyYakeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enable MS-compatible secure boot with OVMF
Date: Thu, 15 Feb 2024 20:34:53 +0000
Message-ID: <284874.c1947298858@nixpkgs.nixlore.dev>
In-Reply-To: <284874@nixpkgs.nixlore.dev>
References: <284874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284874#issuecomment-1947298858
X-GitHub-Login: AshleyYakeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @AshleyYakeley are you able or have you tested this to ensure it meets your needs?

Yes, this works for me. I used `"${packages.OVMFFull.fd}/FV/OVMF_CODE.ms.fd"` and `"${packages.OVMFFull.fd}/FV/OVMF_VARS.ms.fd"` from shlevy's branch, and I could get past the hardware check of the Windows 11 installer.
