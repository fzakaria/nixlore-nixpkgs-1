From: "AshleyYakeley" <AshleyYakeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide OVMF files for secure boot
Date: Mon, 12 Feb 2024 20:19:34 +0000
Message-ID: <288184.c1939507001@nixpkgs.nixlore.dev>
In-Reply-To: <288184@nixpkgs.nixlore.dev>
References: <288184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288184#issuecomment-1939507001
X-GitHub-Login: AshleyYakeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy It's the same thing: in the Debian `ovmf` package, `OVMF_CODE_4M.ms.fd` is a symlink to `OVMF_CODE_4M.secboot.fd`.
